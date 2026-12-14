<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema ZonaStiker pada ../kontrak/openapi.yaml. */
class ZonaStikerResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'warna' => $this->warna,
            'nama' => $this->nama,
            'cakupan_asal' => array_values((array) $this->cakupan_asal),
            'dasar_resmi' => $this->dasar_resmi,
        ];
    }
}
