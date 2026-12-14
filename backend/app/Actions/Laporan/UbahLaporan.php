<?php

namespace App\Actions\Laporan;

use App\Exceptions\GalatDomain;
use App\Models\Laporan;

/**
 * Ubah status / prioritas / catatan laporan (docs/06 § Laporan).
 *
 * Status hanya boleh maju. Memundurkan `selesai` ke `baru` akan menghapus
 * `selesai_at` dan dengan itu jam mulai retensi data_anak, jadi ditolak 409.
 */
class UbahLaporan
{
    /** Urutan status; indeks yang lebih besar berarti lebih maju. */
    public const URUTAN = ['baru', 'ditugaskan', 'ditangani', 'selesai', 'diarsipkan'];

    /** Kolom waktu yang dicap saat status tercapai. */
    private const CAP = ['ditugaskan' => 'ditugaskan_at', 'ditangani' => 'ditangani_at', 'selesai' => 'selesai_at'];

    /** @param array<string, mixed> $data */
    public function __invoke(Laporan $laporan, array $data): Laporan
    {
        $atribut = array_filter([
            'prioritas' => $data['prioritas'] ?? null,
            'catatan' => $data['catatan'] ?? null,
            'lokasi_teks' => $data['lokasi_teks'] ?? null,
        ], fn ($nilai) => $nilai !== null);

        if (isset($data['status'])) {
            $this->pastikanMaju($laporan, (string) $data['status']);
            $atribut['status'] = $data['status'];
            $kolom = self::CAP[$data['status']] ?? null;
            if ($kolom !== null && $laporan->{$kolom} === null) {
                $atribut[$kolom] = now();
            }
        }

        if (isset($data['geom'])) {
            $atribut['geom'] = Laporan::dariGeoJson($data['geom']);
        }

        $laporan->update($atribut);

        return $laporan->muatGeometri();
    }

    private function pastikanMaju(Laporan $laporan, string $tujuan): void
    {
        $dari = array_search($laporan->status, self::URUTAN, true);
        $ke = array_search($tujuan, self::URUTAN, true);

        if ($dari === false || $ke === false || $ke < $dari) {
            throw GalatDomain::statusTidakSesuai(
                'Status laporan hanya boleh maju.',
                ['status_sekarang' => $laporan->status, 'diminta' => $tujuan],
            );
        }
    }
}
