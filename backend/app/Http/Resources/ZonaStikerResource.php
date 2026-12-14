<?php

namespace App\Http\Resources;

use App\Models\ZonaStiker;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema ZonaStiker pada ../kontrak/openapi.yaml. */
/** @mixin ZonaStiker */
class ZonaStikerResource extends JsonResource
{
    /** @return array<string, mixed> */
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
