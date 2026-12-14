<?php

namespace App\Actions\Parkir;

use App\Exceptions\GalatDomain;
use App\Models\Haul;
use App\Models\KantongParkir;
use App\Models\LogAudit;
use App\Models\MutasiParkir;
use App\Models\Pengguna;
use App\Support\Kejadian;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Carbon;

/**
 * Catat kendaraan masuk/keluar satu kantong parkir (docs/06 § Mutasi kantong parkir offline).
 * Idempoten per client_uuid; proyeksi terisi dihitung ulang dalam transaksi yang sama.
 */
class CatatMutasiParkir
{
    public function __construct(private readonly HitungTerisiKp $hitungTerisi) {}

    /**
     * @param  array{arah: string, jenis: string, jumlah: int, zona_stiker_id?: string|null, client_uuid: string, waktu: string}  $data
     * @return array{status: string, model: Model|\stdClass}
     */
    public function __invoke(KantongParkir $kp, array $data, Pengguna $pengguna): array
    {
        $fase = null;

        try {
            return $this->simpan($kp, $data, $pengguna, $fase);
        } catch (GalatDomain $e) {
            // Audit penolakan ditulis DI LUAR transaksi: pemeriksaan kapasitas kini berjalan
            // di dalamnya (agar aman dari lomba), dan apa pun yang ditulis di sana ikut
            // di-rollback bersama penolakannya — jejaknya akan hilang justru saat dibutuhkan.
            // docs/06 dan docs/14 mewajibkan KEDUA penyimpangan dicatat, bukan hanya
            // kapasitas: fase yang tak aktif pun penyimpangan lapangan yang perlu jejak.
            if (in_array($e->kode, ['kapasitas_terlampaui', 'fase_tidak_aktif'], true)) {
                LogAudit::catat(
                    aksi: 'mutasi_parkir_ditolak',
                    entitas: 'kantong_parkir',
                    entitasId: $kp->id,
                    perubahan: ['alasan' => $e->kode] + $e->detail,
                    penggunaId: $pengguna->id,
                );
            }

            throw $e;
        }
    }

    /**
     * @param  array{arah: string, jenis: string, jumlah: int, zona_stiker_id?: string|null, client_uuid: string, waktu: string}  $data
     * @return array{status: string, model: Model|\stdClass}
     */
    private function simpan(KantongParkir $kp, array $data, Pengguna $pengguna, ?string &$fase): array
    {
        return Kejadian::catat(
            'mutasi_parkir',
            $data['client_uuid'],
            // Closure biasa, bukan arrow function: $fase baru terisi oleh $periksa,
            // dan arrow function menangkap nilainya pada saat didefinisikan (masih null).
            function () use ($kp, $data, $pengguna, &$fase) {
                return MutasiParkir::create([
                    'id' => $data['client_uuid'],
                    'kantong_parkir_id' => $kp->id,
                    'arah' => $data['arah'],
                    'jenis' => $data['jenis'],
                    'jumlah' => $data['jumlah'],
                    'zona_stiker_id' => $data['zona_stiker_id'] ?? null,
                    'fase' => $fase,
                    'client_uuid' => $data['client_uuid'],
                    'waktu' => Carbon::parse($data['waktu']),
                    'pengguna_id' => $pengguna->id,
                ]);
            },
            fn () => ($this->hitungTerisi)($kp),
            function () use ($kp, $data, &$fase) {
                // Baris KP dikunci lebih dulu: dua pengeluaran serentak dengan UUID berbeda
                // sama-sama lolos bila terisi dibaca tanpa kunci, dan proyeksinya bisa
                // ditimpa oleh total yang kehilangan kejadian lain.
                $terkunci = KantongParkir::whereKey($kp->id)->lockForUpdate()->firstOrFail();
                $kp->setRawAttributes($terkunci->getAttributes() + $kp->getAttributes(), true);

                $fase = $this->faseAktif();
                $this->tolakBilaMelebihiTerisi($terkunci, $data);
            },
        );
    }

    /**
     * Fase dicap server dari haul yang aktif; klien tidak mengirimnya
     * (kontrak MutasiParkirInput tak punya field fase). Tanpa fase aktif,
     * kejadian lapangan tidak punya konteks dan ditolak.
     */
    private function faseAktif(): string
    {
        $fase = Haul::aktif()?->fase_aktif;

        if ($fase === null) {
            throw GalatDomain::faseTidakAktif(null);
        }

        return $fase;
    }

    /** @param array{arah: string, jenis: string, jumlah: int} $data */
    private function tolakBilaMelebihiTerisi(KantongParkir $kp, array $data): void
    {
        if ($data['arah'] !== 'keluar') {
            return;
        }

        $terisi = (int) $kp->{'terisi_'.$data['jenis']};
        if ($data['jumlah'] <= $terisi) {
            return;
        }

        throw GalatDomain::kapasitasTerlampaui(
            'Jumlah keluar melebihi kendaraan yang tercatat di kantong parkir ini.',
            ['terisi_sekarang' => $terisi, 'jenis' => $data['jenis'], 'diminta' => $data['jumlah']],
        );
    }
}
