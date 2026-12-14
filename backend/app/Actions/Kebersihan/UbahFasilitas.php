<?php

namespace App\Actions\Kebersihan;

use App\Models\FasilitasKebersihan;
use App\Models\KondisiFasilitas;
use App\Models\Pengguna;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

/**
 * Ubah data atau kondisi satu fasilitas kebersihan (docs/06 § Kebersihan).
 *
 * Perubahan kondisi SELALU meninggalkan kejadian di `kondisi_fasilitas`, bukan
 * hanya menimpa kolom: riwayat toilet yang berulang kali penuh adalah bahan
 * perencanaan haul berikutnya, dan kolom yang ditimpa menghapusnya.
 */
class UbahFasilitas
{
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
                $atribut['kondisi'] = $kondisiBaru;
                $atribut['diperbarui_at'] = now();
                $atribut['diperbarui_oleh'] = $pengguna->id;
                $this->catatKejadian($fasilitas, $data, $pengguna, (string) $kondisiBaru);
            }

            $fasilitas->update($atribut);

            return $fasilitas->muatGeometri();
        });
    }

    /**
     * Idempotensi memakai client_uuid bila klien mengirimnya; laporan dari web
     * yang tidak punya antrean offline tetap dicatat dengan uuid baru.
     *
     * @param  array<string, mixed>  $data
     */
    private function catatKejadian(FasilitasKebersihan $fasilitas, array $data, Pengguna $pengguna, string $kondisi): void
    {
        $clientUuid = $data['client_uuid'] ?? (string) Str::uuid();

        if (KondisiFasilitas::where('client_uuid', $clientUuid)->exists()) {
            return;
        }

        KondisiFasilitas::create([
            'id' => $clientUuid,
            'fasilitas_id' => $fasilitas->id,
            'kondisi' => $kondisi,
            'catatan' => $data['catatan'] ?? null,
            'client_uuid' => $clientUuid,
            'waktu' => isset($data['waktu']) ? Carbon::parse($data['waktu']) : now(),
            'pengguna_id' => $pengguna->id,
        ]);
    }
}
