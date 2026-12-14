<?php

namespace App\Http\Resources;

use App\Models\Jalur;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema Jalur pada ../kontrak/openapi.yaml.
 *
 * `kondisi_terakhir` adalah proyeksi dari kejadian terakhir, bukan kolom status
 * yang ditimpa (docs/20).
 *
 * @mixin Jalur
 */
class JalurResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'kode' => $this->kode,
            'nama' => $this->nama,
            'p_awal_id' => $this->p_awal_id,
            'p_akhir_id' => $this->p_akhir_id,
            'geom' => $this->geometri('geom'),
            'panjang_m' => $this->panjang_m,
            'lajur' => $this->lajur,
            'kondisi_terakhir' => $this->kondisiTerakhir
                ? new KondisiJalurResource($this->kondisiTerakhir)
                : null,
            'aktif' => (bool) $this->aktif,
        ];
    }
}
