<?php

namespace App\Actions\Kebersihan;

use App\Models\FasilitasKebersihan;
use App\Models\KondisiFasilitas;
use App\Models\Pengguna;
use App\Support\Kejadian;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Carbon;
use Illuminate\Support\Str;

/**
 * Kondisi fasilitas sebagai kejadian append-only (docs/06 § Kondisi fasilitas).
 * Dipakai jalur langsung (PATCH) dan antrean offline (/sync/push jenis
 * kondisi_fasilitas) supaya idempotensi dan proyeksinya satu aturan.
 */
class CatatKondisiFasilitas
{
    /**
     * @param  array{kondisi: string, catatan?: string|null, client_uuid?: string|null, waktu?: string|null}  $data
     * @return array{status: string, model: Model|\stdClass}
     */
    public function __invoke(FasilitasKebersihan $fasilitas, array $data, Pengguna $pengguna): array
    {
        // Laporan web tanpa antrean offline tetap dicatat dengan uuid baru.
        $clientUuid = $data['client_uuid'] ?? (string) Str::uuid();

        return Kejadian::catat(
            'kondisi_fasilitas',
            $clientUuid,
            fn () => KondisiFasilitas::create([
                'id' => $clientUuid,
                'fasilitas_id' => $fasilitas->id,
                'kondisi' => $data['kondisi'],
                'catatan' => $data['catatan'] ?? null,
                'client_uuid' => $clientUuid,
                'waktu' => isset($data['waktu']) ? Carbon::parse($data['waktu']) : now(),
                'pengguna_id' => $pengguna->id,
            ]),
            fn () => $fasilitas->update([
                'kondisi' => $data['kondisi'],
                'diperbarui_at' => now(),
                'diperbarui_oleh' => $pengguna->id,
            ]),
        );
    }
}
