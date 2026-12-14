<?php

namespace App\Http\Resources;

use App\Models\RingkasanAi;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema RingkasanAi pada ../kontrak/openapi.yaml.
 *
 * @mixin RingkasanAi
 */
class RingkasanAiResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'periode_mulai' => $this->periode_mulai?->setTimezone(config('app.timezone'))->toIso8601String(),
            'periode_selesai' => $this->periode_selesai?->setTimezone(config('app.timezone'))->toIso8601String(),
            'isi' => $this->isi,
            'rekomendasi' => $this->rekomendasi,
            'status' => $this->status,
            'dibuat_at' => $this->dibuat_at?->setTimezone(config('app.timezone'))->toIso8601String(),
        ];
    }
}
