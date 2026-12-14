<?php

namespace App\Http\Resources;

use App\Actions\Dapur\HitungPorsiDapur;
use App\Models\Dapur;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema Dapur pada ../kontrak/openapi.yaml.
 *
 * Porsi hari ini dihitung dari kejadian saat dibaca, bukan dari kolom yang
 * ditimpa: "hari ini" bergeser tiap tengah malam (docs/20).
 *
 * @mixin Dapur
 */
class DapurResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        $porsi = app(HitungPorsiDapur::class)($this->resource);

        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'organisasi_id' => $this->organisasi_id,
            'nama' => $this->nama,
            'geom' => $this->geometri('geom'),
            'kapasitas_porsi' => (int) $this->kapasitas_porsi,
            'jam_buka' => $this->jam_buka,
            'porsi_masak_hari_ini' => $porsi['porsi_masak_hari_ini'],
            'porsi_salur_hari_ini' => $porsi['porsi_salur_hari_ini'],
            'aktif' => (bool) $this->aktif,
        ];
    }
}
