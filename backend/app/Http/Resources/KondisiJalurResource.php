<?php

namespace App\Http\Resources;

use App\Models\KondisiJalur;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema KondisiJalur pada ../kontrak/openapi.yaml.
 *
 * @mixin KondisiJalur
 */
class KondisiJalurResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'jalur_id' => $this->jalur_id,
            'status' => $this->status,
            'catatan' => $this->catatan,
            'waktu' => $this->waktu?->setTimezone(config('app.timezone'))->toIso8601String(),
            'pengguna_id' => $this->pengguna_id,
        ];
    }
}
