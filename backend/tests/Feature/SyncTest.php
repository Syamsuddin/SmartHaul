<?php

namespace Tests\Feature;

use App\Models\Haul;
use App\Models\KantongParkir;
use App\Models\Laporan;
use App\Models\MutasiParkir;
use App\Models\Penugasan;
use App\Models\Posko;
use App\Models\Relawan;
use App\Models\SyncPenolakan;
use App\Models\SyncPerangkat;
use App\Support\Nik;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Str;
use Tests\TestCase;

/** Kriteria docs/23 § F-17 — pull delta untuk lingkup pengguna. */
class SyncTest extends TestCase
{
    use RefreshDatabase;

    protected $seed = true;

    private function pull(string $username, string $sejak = '2000-01-01T00:00:00+08:00'): array
    {
        return $this->getJson('/api/v1/sync/pull?sejak='.urlencode($sejak), $this->masuk($username))
            ->assertOk()->json();
    }

    /**
     * @param  list<array<string, mixed>>  $item
     * @return array<string, mixed>
     */
    private function push(array $item, string $akun = 'parkir1', string $perangkat = 'hp-uji'): array
    {
        return $this->postJson('/api/v1/sync/push', ['perangkat_id' => $perangkat, 'item' => $item], $this->masuk($akun))
            ->assertOk()->json();
    }

    /** @return array<string, mixed> */
    private function itemMutasi(KantongParkir $kp, int $jumlah = 5, string $jenis = 'r2', string $arah = 'masuk'): array
    {
        return [
            'client_uuid' => (string) Str::uuid(),
            'jenis' => 'mutasi_parkir',
            'target_id' => $kp->id,
            'payload' => ['arah' => $arah, 'jenis' => $jenis, 'jumlah' => $jumlah],
            'waktu' => now()->toIso8601String(),
        ];
    }

    public function test_batch_besar_idempoten_dan_cepat(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();
        $item = collect(range(1, 200))->map(fn () => $this->itemMutasi($kp, 1))->all();

        $mulai = microtime(true);
        $pertama = $this->push($item);
        $durasi = microtime(true) - $mulai;

        $this->assertCount(200, $pertama['hasil']);
        $this->assertSame(200, collect($pertama['hasil'])->where('status', 'diterima')->count());
        $this->assertSame(200, MutasiParkir::count());
        $this->assertSame(200, $kp->fresh()->terisi_r2);
        $this->assertLessThan(3.0, $durasi, 'batch harus selesai di bawah 3 detik');

        $kedua = $this->push($item);
        $this->assertSame(200, collect($kedua['hasil'])->where('status', 'duplikat')->count());
        $this->assertSame(200, MutasiParkir::count(), 'kiriman ulang tidak menambah baris');
        $this->assertSame(200, $kp->fresh()->terisi_r2, 'angka tidak berubah');

        $serverId = collect($pertama['hasil'])->pluck('server_id')->sort()->values();
        $this->assertSame($serverId->all(), collect($kedua['hasil'])->pluck('server_id')->sort()->values()->all());
    }

    public function test_item_ditolak_tidak_menggagalkan_item_lain(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();
        $item = [
            $this->itemMutasi($kp, 5),
            $this->itemMutasi($kp, 99),                                   // di luar batas 1..50
            ['client_uuid' => (string) Str::uuid(), 'jenis' => 'laporan', 'target_id' => null,
                'payload' => ['jenis' => 'medis'], 'waktu' => now()->toIso8601String()],
            $this->itemMutasi($kp, 3),
        ];

        $hasil = collect($this->push($item)['hasil']);

        $this->assertSame(2, $hasil->where('status', 'diterima')->count());
        $this->assertSame(2, $hasil->where('status', 'ditolak')->count());
        $this->assertSame(8, $kp->fresh()->terisi_r2, 'hanya item sah yang terhitung');
        $this->assertSame(2, SyncPenolakan::count(), 'penolakan tercatat untuk audit');
        $this->assertSame('validasi', $hasil->firstWhere('status', 'ditolak')['error']['code']);
    }

    public function test_mutasi_ditolak_saat_fase_belum_ditetapkan(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();
        $sah = $this->itemMutasi($kp, 4);
        $this->push([$sah]);                       // diterima selagi fase masih aktif

        Haul::aktif()->update(['fase_aktif' => null]);
        $hasil = collect($this->push([$this->itemMutasi($kp)])['hasil']);

        $this->assertSame('ditolak', $hasil->first()['status']);
        $this->assertSame('fase_tidak_aktif', $hasil->first()['error']['code']);
        $this->assertSame(1, SyncPenolakan::where('kode_error', 'fase_tidak_aktif')->count());
        $this->assertSame(1, MutasiParkir::count(), 'item yang ditolak tidak menambah baris kejadian');
    }

    public function test_petugas_tanpa_modul_parkir_ditolak(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();

        $hasil = collect($this->push([$this->itemMutasi($kp)], 'dapur1')['hasil']);

        $this->assertSame('ditolak', $hasil->first()['status']);
        $this->assertSame('di_luar_lingkup', $hasil->first()['error']['code']);
    }

    public function test_batch_di_atas_500_ditolak_di_gerbang(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();
        $item = collect(range(1, 501))->map(fn () => $this->itemMutasi($kp, 1))->all();

        $this->postJson('/api/v1/sync/push', ['perangkat_id' => 'hp-uji', 'item' => $item], $this->masuk('parkir1'))
            ->assertStatus(422)->assertJsonPath('error.code', 'validasi');
    }

    public function test_perangkat_tercatat_untuk_dasbor_sinkron(): void
    {
        $kp = KantongParkir::where('kode', 'KP-01')->firstOrFail();
        $this->push([$this->itemMutasi($kp), $this->itemMutasi($kp, 99)], 'parkir1', 'hp-gerbang-3');

        $perangkat = SyncPerangkat::where('perangkat_id', 'hp-gerbang-3')->firstOrFail();
        $this->assertSame(1, $perangkat->item_ditolak);
        $this->assertNotNull($perangkat->terakhir_push_at);
    }

    public function test_pull_awal_membawa_data_acuan(): void
    {
        $data = $this->pull('admin');

        $this->assertSame(400, count($data['posko']));
        $this->assertSame(164, count($data['subposko']));
        $this->assertSame(3, count($data['kantong_parkir']));
        $this->assertSame(3, count($data['zona_stiker']));
        $this->assertSame(23, $data['haul']['ke']);
        $this->assertSame('kedatangan', $data['haul']['fase_aktif']);
    }

    public function test_pull_delta_hanya_membawa_yang_berubah(): void
    {
        $sebelum = now()->addSecond()->toIso8601String();
        $this->travel(2)->seconds();
        KantongParkir::where('kode', 'KP-01')->firstOrFail()->update(['nama' => 'KP Diubah']);

        $data = $this->pull('admin', $sebelum);

        $this->assertSame(0, count($data['posko']), 'posko tidak berubah');
        $this->assertSame(1, count($data['kantong_parkir']));
        $this->assertSame('KP Diubah', $data['kantong_parkir'][0]['nama']);
    }

    public function test_server_time_memakai_zona_wita(): void
    {
        $data = $this->pull('admin');

        $this->assertStringEndsWith('+08:00', $data['server_time'], 'ISO-8601 ber-offset WITA (KONTRAK)');
    }

    public function test_pull_butuh_parameter_sejak(): void
    {
        $this->getJson('/api/v1/sync/pull', $this->masuk('admin'))
            ->assertStatus(422)->assertJsonPath('error.code', 'validasi');
    }

    public function test_relawan_hanya_menerima_lingkupnya(): void
    {
        $data = $this->pull('relawan1');

        $this->assertSame(0, count($data['penugasan']), 'belum ada penugasan untuk relawan demo');
        $this->assertSame(3, count($data['kantong_parkir']), 'data acuan tetap dikirim');
    }

    public function test_geometri_kantong_parkir_terbawa_sebagai_geojson(): void
    {
        $data = $this->pull('admin');
        $kp = collect($data['kantong_parkir'])->firstWhere('kode', 'KP-01');

        $this->assertSame('Point', $kp['titik']['type']);
        $this->assertGreaterThan(100, $kp['titik']['coordinates'][0], 'bujur Kalsel ~114');
        $this->assertLessThan(0, $kp['titik']['coordinates'][1], 'lintang selatan negatif');
        $this->assertSame(['bus' => 0, 'r4' => 0, 'r2' => 0], $kp['terisi'], 'proyeksi awal nol');
    }

    public function test_push_laporan_membuat_laporan_dan_idempoten(): void
    {
        $uuid = (string) Str::uuid();
        $item = [[
            'client_uuid' => $uuid,
            'jenis' => 'laporan',
            'payload' => ['jenis' => 'kemacetan', 'deskripsi' => 'Antrean panjang di simpang pasar.'],
            'waktu' => now()->toIso8601String(),
        ]];

        $pertama = $this->push($item, 'parkir1');
        $this->assertSame('diterima', $pertama['hasil'][0]['status']);
        $this->assertSame(1, Laporan::count());

        $kedua = $this->push($item, 'parkir1');
        $this->assertSame('duplikat', $kedua['hasil'][0]['status']);
        $this->assertSame(1, Laporan::count());
    }

    public function test_push_checkin_mengisi_checkin_at(): void
    {
        $relawan = Relawan::create([
            'nama_lengkap' => 'Relawan Sinkron',
            'nik' => '6303010101900041',
            'nik_hash' => Nik::hash('6303010101900041'),
            'qr_token' => Str::random(32),
            'status_keanggotaan' => 'aktif',
        ]);
        Penugasan::create([
            'relawan_id' => $relawan->id,
            'haul_id' => Haul::aktif()->id,
            'posko_id' => Posko::value('id'),
            'status' => 'aktif',
        ]);

        $hasil = $this->push([[
            'client_uuid' => (string) Str::uuid(),
            'jenis' => 'checkin',
            'payload' => ['qr_token' => $relawan->qr_token],
            'waktu' => now()->toIso8601String(),
        ]], 'parkir1');

        $this->assertSame('diterima', $hasil['hasil'][0]['status']);
        $this->assertNotNull(Penugasan::where('relawan_id', $relawan->id)->value('checkin_at'));
    }

    public function test_push_laporan_dengan_payload_cacat_ditolak_tanpa_menjatuhkan_batch(): void
    {
        $hasil = $this->push([
            [
                'client_uuid' => (string) Str::uuid(),
                'jenis' => 'laporan',
                'payload' => ['jenis' => 'bukan_jenis', 'deskripsi' => 'Salah jenis.'],
                'waktu' => now()->toIso8601String(),
            ],
            [
                'client_uuid' => (string) Str::uuid(),
                'jenis' => 'laporan',
                'payload' => ['jenis' => 'medis', 'deskripsi' => 'Jemaah pingsan di shaf depan.'],
                'waktu' => now()->toIso8601String(),
            ],
        ], 'parkir1');

        $this->assertSame('ditolak', $hasil['hasil'][0]['status']);
        $this->assertSame('validasi', $hasil['hasil'][0]['error']['code']);
        $this->assertSame('diterima', $hasil['hasil'][1]['status']);
        $this->assertSame(1, Laporan::count());
    }

    public function test_identitas_kejadian_diambil_dari_amplop_bukan_payload(): void
    {
        $kp = KantongParkir::where('aktif', true)->firstOrFail();
        $amplopA = (string) Str::uuid();
        $amplopB = (string) Str::uuid();
        $palsu = (string) Str::uuid();

        // Dua kejadian berbeda yang payload-nya membawa client_uuid sama: bila payload
        // menang, keduanya menyatu jadi satu dan satu kejadian lapangan hilang.
        $hasil = $this->push([
            [
                'client_uuid' => $amplopA,
                'jenis' => 'mutasi_parkir',
                'target_id' => $kp->id,
                'payload' => ['arah' => 'masuk', 'jenis' => 'r2', 'jumlah' => 3, 'client_uuid' => $palsu],
                'waktu' => now()->toIso8601String(),
            ],
            [
                'client_uuid' => $amplopB,
                'jenis' => 'mutasi_parkir',
                'target_id' => $kp->id,
                'payload' => ['arah' => 'masuk', 'jenis' => 'r2', 'jumlah' => 4, 'client_uuid' => $palsu],
                'waktu' => now()->toIso8601String(),
            ],
        ], 'parkir1');

        $this->assertSame('diterima', $hasil['hasil'][0]['status']);
        $this->assertSame('diterima', $hasil['hasil'][1]['status'], 'kejadian kedua tidak boleh dianggap duplikat');
        $this->assertSame($amplopA, $hasil['hasil'][0]['client_uuid']);
        $this->assertSame($amplopB, $hasil['hasil'][1]['client_uuid']);

        $this->assertSame(1, MutasiParkir::where('client_uuid', $amplopA)->count());
        $this->assertSame(1, MutasiParkir::where('client_uuid', $amplopB)->count());
        $this->assertSame(0, MutasiParkir::where('client_uuid', $palsu)->count(),
            'client_uuid dari payload tidak boleh menjadi kunci idempotensi');
    }

    public function test_item_cacat_bentuk_tidak_menjatuhkan_batch(): void
    {
        $kp = KantongParkir::where('aktif', true)->firstOrFail();

        // Dulu aturan per-item ada di FormRequest, sehingga satu item tanpa waktu
        // membuat SELURUH batch 422: saudara yang sah tak diproses, penolakan tak tercatat.
        $hasil = $this->push([
            ['client_uuid' => (string) Str::uuid(), 'jenis' => 'mutasi_parkir', 'payload' => []],
            $this->itemMutasi($kp),
        ], 'parkir1');

        $this->assertSame('ditolak', $hasil['hasil'][0]['status']);
        $this->assertSame('validasi', $hasil['hasil'][0]['error']['code']);
        $this->assertSame('diterima', $hasil['hasil'][1]['status']);
        $this->assertSame(1, SyncPenolakan::count());
    }

    public function test_payload_laporan_ditolak_tidak_menyimpan_data_anak(): void
    {
        $hasil = $this->push([[
            'client_uuid' => (string) Str::uuid(),
            'jenis' => 'laporan',
            'payload' => [
                'jenis' => 'bukan_jenis',
                'deskripsi' => 'Salah jenis.',
                'pelapor_hp' => '081277778888',
                'data_anak' => ['nama' => 'Anak', 'usia' => 5],
            ],
            'waktu' => now()->toIso8601String(),
        ]], 'parkir1');

        $this->assertSame('ditolak', $hasil['hasil'][0]['status']);

        $tersimpan = json_encode(SyncPenolakan::firstOrFail()->payload);
        $this->assertStringNotContainsString('081277778888', $tersimpan,
            'payload yang ditolak tidak boleh menjadi tempat penyimpanan data pribadi di luar retensi');
        $this->assertStringNotContainsString('"nama":"Anak"', $tersimpan);
        $this->assertStringContainsString('DIREDAKSI', $tersimpan);
    }
}
