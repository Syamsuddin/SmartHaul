<?php

namespace App\Http\Resources;

use App\Models\Pengguna;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema Pengguna pada ../kontrak/openapi.yaml. Password & token tidak pernah keluar. */
/** @mixin Pengguna */
class PenggunaResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'nama' => $this->nama,
            'username' => $this->username,
            'hp' => $this->hp,
            'peran' => $this->peran,
            'modul' => array_values((array) $this->modul),
            'organisasi_id' => $this->organisasi_id,
            'zona_koordinasi_id' => $this->zona_koordinasi_id,
            'relawan_id' => $this->relawan_id,
            'aktif' => (bool) $this->aktif,
            'last_login_at' => $this->last_login_at?->setTimezone(config('app.timezone'))->toIso8601String(),
        ];
    }
}
