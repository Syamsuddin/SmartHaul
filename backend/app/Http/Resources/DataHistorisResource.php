<?php

namespace App\Http\Resources;

use App\Models\DataHistoris;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema DataHistoris pada ../kontrak/openapi.yaml. */
/** @mixin DataHistoris */
class DataHistorisResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'metrik' => $this->metrik,
            'objek_id' => $this->objek_id,
            'nilai' => (float) $this->nilai,
            'sumber' => $this->sumber,
        ];
    }
}
