<?php

namespace App\Http\Resources;

use App\Models\Posko;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema Posko pada ../kontrak/openapi.yaml; geom sebagai GeoJSON [lng, lat]. */
/** @mixin Posko */
class PoskoResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'zona_koordinasi_id' => $this->zona_koordinasi_id,
            'nomor' => $this->nomor,
            'nama' => $this->nama,
            'geom' => $this->geometri('geom'),
            'frekuensi_radio' => $this->frekuensi_radio,
            'aktif' => (bool) $this->aktif,
            'jumlah_subposko' => (int) ($this->subposko_count ?? 0),
            'jumlah_relawan_aktif' => (int) ($this->relawan_aktif_count ?? 0),
        ];
    }
}
