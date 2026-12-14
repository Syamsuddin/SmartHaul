<?php

namespace App\Http\Resources;

use App\Models\Pengumuman;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema Pengumuman pada ../kontrak/openapi.yaml.
 *
 * @mixin Pengumuman
 */
class PengumumanResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'judul' => $this->judul,
            'isi' => $this->isi,
            'sasaran' => $this->sasaran,
            'sasaran_id' => $this->sasaran_id,
            'status' => $this->status,
            'terbit_at' => $this->terbit_at?->setTimezone(config('app.timezone'))->toIso8601String(),
            'pengguna_id' => $this->pengguna_id,
        ];
    }
}
