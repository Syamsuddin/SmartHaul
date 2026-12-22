<?php

namespace App\Actions\Kebersihan;

use App\Models\FasilitasKebersihan;
use App\Models\Pengguna;
use Illuminate\Support\Facades\DB;

/**
 * Ubah data atau kondisi satu fasilitas kebersihan (docs/06 § Kebersihan).
 *
 * Perubahan kondisi SELALU meninggalkan kejadian di `kondisi_fasilitas`, bukan
 * hanya menimpa kolom: riwayat toilet yang berulang kali penuh adalah bahan
 * perencanaan haul berikutnya, dan kolom yang ditimpa menghapusnya.
 */
class UbahFasilitas
{
    public function __construct(private readonly CatatKondisiFasilitas $catatKondisi) {}

    /** @param array<string, mixed> $data */
    public function __invoke(FasilitasKebersihan $fasilitas, array $data, Pengguna $pengguna): FasilitasKebersihan
    {
        $kondisiBaru = $data['kondisi'] ?? null;

        return DB::transaction(function () use ($fasilitas, $data, $pengguna, $kondisiBaru) {
            $atribut = array_filter([
                'jenis' => $data['jenis'] ?? null,
                'nama' => $data['nama'] ?? null,
                'aktif' => $data['aktif'] ?? null,
            ], fn ($nilai) => $nilai !== null);

            if (isset($data['geom'])) {
                $atribut['geom'] = FasilitasKebersihan::dariGeoJson($data['geom']);
            }

            if ($kondisiBaru !== null) {
                ($this->catatKondisi)($fasilitas, $data + ['kondisi' => $kondisiBaru], $pengguna);
            }

            if ($atribut !== []) {
                $fasilitas->update($atribut);
            }

            return $fasilitas->muatGeometri();
        });
    }
}
