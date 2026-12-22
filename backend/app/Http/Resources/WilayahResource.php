<?php

namespace App\Http\Resources;

use App\Models\RefDesaKelurahan;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema Wilayah pada ../kontrak/openapi.yaml; dipakai ref_kecamatan & ref_desa_kelurahan. */
/** @mixin RefDesaKelurahan */
class WilayahResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'kode' => $this->kode,
            'nama' => $this->nama,
            'kecamatan_id' => $this->resource instanceof RefDesaKelurahan ? $this->ref_kecamatan_id : null,
        ];
    }
}
