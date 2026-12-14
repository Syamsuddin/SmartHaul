<?php

namespace App\Http\Resources;

use App\Models\Prediksi;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema Prediksi pada ../kontrak/openapi.yaml.
 *
 * @mixin Prediksi
 */
class PrediksiResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'objek' => $this->objek,
            'nilai' => $this->nilai,
            'rentang_bawah' => $this->rentang_bawah,
            'rentang_atas' => $this->rentang_atas,
            'metode' => $this->metode,
            'penjelasan_ai' => $this->penjelasan_ai,
            'dihitung_at' => $this->dihitung_at?->setTimezone(config('app.timezone'))->toIso8601String(),
        ];
    }
}
