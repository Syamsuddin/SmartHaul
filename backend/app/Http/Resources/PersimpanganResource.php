<?php

namespace App\Http\Resources;

use App\Models\Persimpangan;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema Persimpangan pada ../kontrak/openapi.yaml.
 *
 * @mixin Persimpangan
 */
class PersimpanganResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'kode' => $this->kode,
            'nama' => $this->nama,
            'geom' => $this->geometri('geom'),
            'gerbang_wilayah' => (bool) $this->gerbang_wilayah,
            'aktif' => (bool) $this->aktif,
        ];
    }
}
