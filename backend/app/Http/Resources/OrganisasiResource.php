<?php

namespace App\Http\Resources;

use App\Models\Organisasi;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema Organisasi pada ../kontrak/openapi.yaml. */
/** @mixin Organisasi */
class OrganisasiResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'nama' => $this->nama,
            'jenis' => $this->jenis,
            'kontak_hp' => $this->kontak_hp,
            'aktif' => (bool) $this->aktif,
        ];
    }
}
