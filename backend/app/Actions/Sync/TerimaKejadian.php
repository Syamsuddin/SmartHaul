<?php

namespace App\Actions\Sync;

use App\Actions\Dapur\CatatProduksiDapur;
use App\Actions\Kebersihan\CatatKondisiFasilitas;
use App\Actions\Kesehatan\CatatKunjungan;
use App\Actions\LaluLintas\CatatKondisiJalur;
use App\Actions\Laporan\BuatLaporan;
use App\Actions\Logistik\CatatMutasiLogistik;
use App\Actions\Parkir\CatatMutasiParkir;
use App\Actions\Penugasan\CatatCheckin;
use App\Exceptions\GalatDomain;
use App\Http\Requests\Dapur\ProduksiDapurRequest;
use App\Http\Requests\LaluLintas\KondisiJalurRequest;
use App\Http\Requests\Laporan\BuatLaporanRequest;
use App\Http\Requests\Layanan\KunjunganRequest;
use App\Http\Requests\Logistik\MutasiLogistikRequest;
use App\Http\Requests\Penugasan\CheckinRequest;
use App\Models\Barang;
use App\Models\Dapur;
use App\Models\FasilitasKebersihan;
use App\Models\Jalur;
use App\Models\KantongParkir;
use App\Models\Pengguna;
use App\Models\PoskoKesehatan;
use App\Models\SyncPenolakan;
use App\Support\Kejadian;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;
use Symfony\Component\HttpKernel\Exception\NotFoundHttpException;
use Throwable;

/**
 * Terima antrean kejadian dari perangkat (kontrak POST /sync/push).
 *
 * IDENTITAS KEJADIAN BERASAL DARI AMPLOP, BUKAN PAYLOAD. Operator + pada PHP
 * mempertahankan nilai di sebelah KIRI, jadi amplop selalu ditaruh di kiri: payload
 * yang kebetulan membawa client_uuid atau waktu sendiri tidak boleh menggeser kunci
 * idempotensi yang diakui server dalam hasil batch.
 *
 * Satu item gagal tidak pernah menggagalkan batch (docs/14): tiap item membawa
 * status dan error sendiri. Item yang ditolak dicatat ke sync_penolakan untuk
 * audit lapangan, dan tidak dikirim ulang otomatis oleh klien.
 */
class TerimaKejadian
{
    public function __construct(
        private readonly CatatMutasiParkir $catatMutasiParkir,
        private readonly BuatLaporan $buatLaporan,
        private readonly CatatCheckin $catatCheckin,
        private readonly CatatKondisiJalur $catatKondisiJalur,
        private readonly CatatMutasiLogistik $catatMutasiLogistik,
        private readonly CatatProduksiDapur $catatProduksiDapur,
        private readonly CatatKunjungan $catatKunjungan,
        private readonly CatatKondisiFasilitas $catatKondisiFasilitas,
    ) {}

    /**
     * @param  list<array<string, mixed>>  $item  item MENTAH: bentuknya diperiksa per item
     *                                            di dalam, bukan oleh FormRequest (docs/14)
     * @return list<array{client_uuid: string, status: string, server_id: string|null, error?: array<string, mixed>}>
     */
    public function __invoke(Pengguna $pengguna, string $perangkatId, array $item): array
    {
        $hasil = [];
        $ditolak = 0;

        foreach ($item as $mentah) {
            // Bentuk mentah disimpan terpisah: bila amplopItem() sendiri yang menolak,
            // blok catch hanya punya item mentah, bukan yang sudah tervalidasi.
            try {
                $satu = $this->amplopItem($mentah);
                $kejadian = $this->satuItem($pengguna, $satu);
                $hasil[] = [
                    'client_uuid' => $satu['client_uuid'],
                    'status' => $kejadian['status'],
                    'server_id' => (string) ($kejadian['model']->id ?? $satu['client_uuid']),
                ];
            } catch (Throwable $e) {
                $ditolak++;
                $galat = $this->galat($e);
                $this->catatPenolakan($perangkatId, $mentah, $galat);
                $hasil[] = [
                    'client_uuid' => is_string($mentah['client_uuid'] ?? null) ? $mentah['client_uuid'] : null,
                    'status' => 'ditolak',
                    'server_id' => null,
                    'error' => $galat,
                ];
            }
        }

        $this->catatPerangkat($pengguna, $perangkatId, $ditolak);

        return $hasil;
    }

    /**
     * Simpan jejak penolakan. Kegagalannya TIDAK boleh menjatuhkan batch: payload
     * yang memuat byte NUL ditolak PostgreSQL pada kolom jsonb, dan dulu lemparan itu
     * keluar dari gelung sehingga item-item berikutnya tak pernah diproses dan batch
     * yang sama macet selamanya di setiap percobaan ulang klien.
     *
     * @param  array<string, mixed>  $mentah
     * @param  array<string, mixed>  $galat
     */
    private function catatPenolakan(string $perangkatId, array $mentah, array $galat): void
    {
        try {
            SyncPenolakan::create([
                'perangkat_id' => $perangkatId,
                'client_uuid' => is_string($mentah['client_uuid'] ?? null) ? $mentah['client_uuid'] : (string) Str::uuid(),
                'jenis' => is_string($mentah['jenis'] ?? null) ? $mentah['jenis'] : 'tidak_dikenal',
                'kode_error' => $galat['code'],
                'payload' => $this->redaksi(is_array($mentah['payload'] ?? null) ? $mentah['payload'] : []),
                'waktu' => now(),
            ]);
        } catch (Throwable $e) {
            Log::warning('jejak penolakan sync gagal disimpan', [
                'perangkat_id' => $perangkatId,
                'kode_error' => $galat['code'],
                'galat' => $e::class,
            ]);
        }
    }

    /**
     * Bentuk amplop satu item, diperiksa PER ITEM supaya item cacat menghasilkan
     * `ditolak` tanpa menjatuhkan saudara-saudaranya (docs/14).
     *
     * @param  array<string, mixed>  $satu
     * @return array{client_uuid: string, jenis: string, target_id?: string|null, payload: array<string, mixed>, waktu: string}
     */
    private function amplopItem(array $satu): array
    {
        /** @var array{client_uuid: string, jenis: string, target_id?: string|null, payload: array<string, mixed>, waktu: string} $sah */
        $sah = validator($satu, [
            'client_uuid' => ['required', 'uuid'],
            'jenis' => ['required', 'string', 'max:40'],
            'target_id' => ['nullable', 'uuid'],
            // present, bukan required: kontrak mengizinkan payload objek kosong, dan
            // Laravel mendekodekan {} menjadi array kosong yang gagal pada required.
            'payload' => ['present', 'array'],
            'waktu' => ['required', 'date'],
        ])->validate();

        return $sah;
    }

    /**
     * @param  array{client_uuid: string, jenis: string, target_id?: string|null, payload: array<string, mixed>, waktu: string}  $satu
     * @return array{status: string, model: Model|\stdClass}
     */
    private function satuItem(Pengguna $pengguna, array $satu): array
    {
        return match ($satu['jenis']) {
            'mutasi_parkir' => $this->mutasiParkir($pengguna, $satu),
            'laporan' => $this->laporan($pengguna, $satu),
            'checkin' => $this->checkin($satu),
            'kondisi_jalur' => $this->kondisiJalur($pengguna, $satu),
            'mutasi_logistik' => $this->mutasiLogistik($pengguna, $satu),
            'produksi_dapur' => $this->produksiDapur($pengguna, $satu),
            'kunjungan' => $this->kunjunganKesehatan($pengguna, $satu),
            'kondisi_fasilitas' => $this->kondisiFasilitas($pengguna, $satu),
            // Delapan jenis kontrak sudah dilayani; yang di luar itu ditolak
            // dengan jelas, bukan diterima diam-diam lalu hilang.
            default => throw GalatDomain::statusTidakSesuai(
                'Jenis kejadian "'.$satu['jenis'].'" belum dilayani server ini.',
                ['jenis' => $satu['jenis']],
            ),
        };
    }

    /**
     * Laporan dari antrean offline. Validasi memakai aturan yang sama dengan
     * endpoint langsung supaya jalur online dan offline tak pernah berbeda.
     *
     * @param  array{client_uuid: string, payload: array<string, mixed>, waktu: string}  $satu
     * @return array{status: string, model: Model|\stdClass}
     */
    private function laporan(Pengguna $pengguna, array $satu): array
    {
        $data = ['client_uuid' => $satu['client_uuid'], 'waktu' => $satu['waktu']] + $satu['payload'];
        $data = validator($data, (new BuatLaporanRequest)->rules())->validate();

        return ($this->buatLaporan)($data, $pengguna);
    }

    /**
     * @param  array{client_uuid: string, payload: array<string, mixed>, waktu: string}  $satu
     * @return array{status: string, model: Model|\stdClass}
     */
    private function checkin(array $satu): array
    {
        $data = ['client_uuid' => $satu['client_uuid'], 'waktu' => $satu['waktu']] + $satu['payload'];
        /** @var array{qr_token: string, client_uuid: string, waktu: string, penugasan_id?: string|null, lat?: float|null, lng?: float|null} $data */
        $data = validator($data, (new CheckinRequest)->rules())->validate();

        return ($this->catatCheckin)($data);
    }

    /**
     * @param  array{client_uuid: string, target_id?: string|null, payload: array<string, mixed>, waktu: string}  $satu
     * @return array{status: string, model: Model|\stdClass}
     */
    private function mutasiParkir(Pengguna $pengguna, array $satu): array
    {
        if (! $pengguna->punyaModul('parkir')) {
            throw GalatDomain::diLuarLingkup('modul parkir');
        }

        $kp = KantongParkir::where('aktif', true)->find($satu['target_id'] ?? null);
        if ($kp === null) {
            throw new NotFoundHttpException('Kantong parkir tidak ditemukan.');
        }

        $data = ['client_uuid' => $satu['client_uuid'], 'waktu' => $satu['waktu']] + $satu['payload'];
        $this->validasiMutasi($data);

        return ($this->catatMutasiParkir)($kp, $data, $pengguna);
    }

    /** @param array<string, mixed> $data */
    private function validasiMutasi(array $data): void
    {
        validator($data, [
            'arah' => ['required', 'in:masuk,keluar'],
            'jenis' => ['required', 'in:bus,r4,r2'],
            'jumlah' => ['required', 'integer', 'between:1,50'],
            'zona_stiker_id' => ['nullable', 'uuid', 'exists:zona_stiker,id'],
            'client_uuid' => ['required', 'uuid'],
            'waktu' => ['required', 'date'],
        ])->validate();
    }

    /**
     * @param  array{client_uuid: string, target_id?: string|null, payload: array<string, mixed>, waktu: string}  $satu
     * @return array{status: string, model: Model|\stdClass}
     */
    private function kondisiJalur(Pengguna $pengguna, array $satu): array
    {
        // Jalur offline melewati controller, jadi policy-nya ditegakkan di sini juga.
        // Tanpa ini, petugas bermodul parkir saja dapat menutup jalan lewat /sync/push,
        // padahal endpoint langsungnya menolaknya.
        if (! $pengguna->can('laporKondisi', Jalur::class)) {
            throw GalatDomain::diLuarLingkup('hak melaporkan kondisi jalur');
        }

        $jalur = Jalur::where('aktif', true)->find($satu['target_id'] ?? null);
        if ($jalur === null) {
            throw new NotFoundHttpException('Jalur tidak ditemukan.');
        }

        $data = ['client_uuid' => $satu['client_uuid'], 'waktu' => $satu['waktu']] + $satu['payload'];
        /** @var array{status: string, catatan?: string|null, client_uuid: string, waktu: string} $data */
        $data = validator($data, (new KondisiJalurRequest)->rules())->validate();

        return ($this->catatKondisiJalur)($jalur, $data, $pengguna);
    }

    /**
     * @param  array{client_uuid: string, payload: array<string, mixed>, waktu: string}  $satu
     * @return array{status: string, model: Model|\stdClass}
     */
    private function mutasiLogistik(Pengguna $pengguna, array $satu): array
    {
        if (! $pengguna->punyaModul('logistik') && ! $pengguna->adalahAdmin()) {
            throw GalatDomain::diLuarLingkup('modul logistik');
        }

        $data = ['client_uuid' => $satu['client_uuid'], 'waktu' => $satu['waktu']] + $satu['payload'];
        /** @var array{barang_id: string, arah: string, jumlah: float|int, sumber_donatur?: string|null, tujuan?: string|null, client_uuid: string, waktu: string} $data */
        $data = validator($data, (new MutasiLogistikRequest)->rules())->validate();

        $barang = Barang::where('aktif', true)->find($data['barang_id']);
        if ($barang === null) {
            throw new NotFoundHttpException('Barang tidak ditemukan.');
        }

        return ($this->catatMutasiLogistik)($barang, $data, $pengguna);
    }

    /**
     * @param  array{client_uuid: string, target_id?: string|null, payload: array<string, mixed>, waktu: string}  $satu
     * @return array{status: string, model: Model|\stdClass}
     */
    private function produksiDapur(Pengguna $pengguna, array $satu): array
    {
        if (! $pengguna->punyaModul('dapur') && ! $pengguna->adalahAdmin()) {
            throw GalatDomain::diLuarLingkup('modul dapur');
        }

        $dapur = Dapur::where('aktif', true)->find($satu['target_id'] ?? null);
        if ($dapur === null) {
            throw new NotFoundHttpException('Dapur tidak ditemukan.');
        }

        $data = ['client_uuid' => $satu['client_uuid'], 'waktu' => $satu['waktu']] + $satu['payload'];
        /** @var array{porsi_masak?: int|null, porsi_salur?: int|null, client_uuid: string, waktu: string} $data */
        $data = validator($data, (new ProduksiDapurRequest)->rules())->validate();

        return ($this->catatProduksiDapur)($dapur, $data, $pengguna);
    }

    /**
     * @param  array{client_uuid: string, target_id?: string|null, payload: array<string, mixed>, waktu: string}  $satu
     * @return array{status: string, model: Model|\stdClass}
     */
    private function kunjunganKesehatan(Pengguna $pengguna, array $satu): array
    {
        if (! $pengguna->punyaModul('kesehatan') && ! $pengguna->adalahAdmin()) {
            throw GalatDomain::diLuarLingkup('modul kesehatan');
        }

        $posko = PoskoKesehatan::where('aktif', true)->find($satu['target_id'] ?? null);
        if ($posko === null) {
            throw new NotFoundHttpException('Posko kesehatan tidak ditemukan.');
        }

        $data = ['client_uuid' => $satu['client_uuid']] + $satu['payload'] + ['jam' => $satu['waktu']];
        /** @var array{jam: string, jumlah: int, kategori_keluhan?: string|null, dirujuk?: int|null, client_uuid: string} $data */
        $data = validator($data, (new KunjunganRequest)->rules())->validate();

        return ($this->catatKunjungan)($posko, $data, $pengguna);
    }

    /**
     * Kondisi fasilitas dari antrean offline (G-04). Hanya kondisi & catatan —
     * relawan boleh melaporkan toilet penuh, bukan mengubah data induk fasilitas
     * (docs/06 § P-08); policy yang sama dengan endpoint langsung ditegakkan di sini.
     *
     * @param  array{client_uuid: string, target_id?: string|null, payload: array<string, mixed>, waktu: string}  $satu
     * @return array{status: string, model: Model|\stdClass}
     */
    private function kondisiFasilitas(Pengguna $pengguna, array $satu): array
    {
        if (! $pengguna->can('update', FasilitasKebersihan::class)) {
            throw GalatDomain::diLuarLingkup('hak melaporkan kondisi fasilitas');
        }

        $fasilitas = FasilitasKebersihan::where('aktif', true)->find($satu['target_id'] ?? null);
        if ($fasilitas === null) {
            throw new NotFoundHttpException('Fasilitas kebersihan tidak ditemukan.');
        }

        $data = ['client_uuid' => $satu['client_uuid'], 'waktu' => $satu['waktu']] + $satu['payload'];
        /** @var array{kondisi: string, catatan?: string|null, client_uuid: string, waktu: string} $data */
        $data = validator($data, [
            'kondisi' => ['required', 'in:baik,perlu_perhatian,rusak,penuh'],
            'catatan' => ['nullable', 'string', 'max:500'],
            'client_uuid' => ['required', 'uuid'],
            'waktu' => ['required', 'date'],
        ])->validate();

        return ($this->catatKondisiFasilitas)($fasilitas, $data, $pengguna);
    }

    /**
     * Payload yang ditolak disimpan untuk audit lapangan — tetapi tanpa data pribadi.
     * Laporan anak hilang yang ditolak akan menaruh foto dan identitas anak di
     * sync_penolakan, di luar jangkauan retensi HapusDataAnak (docs/21).
     *
     * @param  array<string, mixed>  $payload
     * @return array<string, mixed>
     */
    private function redaksi(array $payload): array
    {
        foreach (['data_anak', 'pelapor_hp', 'nik', 'alamat', 'pas_foto_base64', 'foto_ktp_base64'] as $kunci) {
            if (array_key_exists($kunci, $payload)) {
                $payload[$kunci] = '[DIREDAKSI]';
            }
        }

        // Byte NUL sah di JSON tetapi ditolak PostgreSQL pada jsonb maupun text.
        return $this->buangNul($payload);
    }

    /**
     * @param  array<string, mixed>  $nilai
     * @return array<string, mixed>
     */
    private function buangNul(array $nilai): array
    {
        foreach ($nilai as $kunci => $satu) {
            if (is_string($satu)) {
                $nilai[$kunci] = str_replace("\0", '', $satu);
            } elseif (is_array($satu)) {
                $nilai[$kunci] = $this->buangNul($satu);
            }
        }

        return $nilai;
    }

    /** @return array<string, mixed> */
    private function galat(Throwable $e): array
    {
        return match (true) {
            $e instanceof GalatDomain => array_filter([
                'code' => $e->kode,
                'message' => $e->getMessage(),
                'details' => $e->detail ?: null,
            ]),
            $e instanceof ValidationException => [
                'code' => 'validasi',
                'message' => 'Periksa kembali isian kejadian ini.',
                'details' => $e->errors(),
            ],
            $e instanceof NotFoundHttpException => [
                'code' => 'tidak_ditemukan',
                'message' => $e->getMessage() ?: 'Data tidak ditemukan.',
            ],
            default => [
                'code' => 'internal',
                'message' => 'Kejadian ini tidak dapat diproses.',
            ],
        };
    }

    /**
     * Upsert, bukan firstOrNew lalu save: dua push serentak dari perangkat yang sama
     * bisa sama-sama menganggap barisnya belum ada, dan yang kalah gagal SETELAH
     * kejadiannya terlanjur tersimpan. Penambahan item_ditolak dilakukan basis data
     * agar hitungan satu push tidak menimpa hitungan push lain.
     */
    private function catatPerangkat(Pengguna $pengguna, string $perangkatId, int $ditolak): void
    {
        DB::table('sync_perangkat')->upsert(
            [[
                'id' => (string) Str::uuid(),
                'perangkat_id' => $perangkatId,
                'pengguna_id' => $pengguna->id,
                'terakhir_push_at' => now(),
                // Nol pada penyisipan; penambahannya selalu lewat increment di bawah,
                // supaya baris baru tidak terhitung dua kali.
                'item_ditolak' => 0,
            ]],
            ['perangkat_id'],
            ['pengguna_id', 'terakhir_push_at'],
        );

        if ($ditolak > 0) {
            DB::table('sync_perangkat')->where('perangkat_id', $perangkatId)->increment('item_ditolak', $ditolak);
        }
    }
}
