<?php

namespace App\Http\Resources;

use App\Models\Haul;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema Haul pada ../kontrak/openapi.yaml. */
/** @mixin Haul */
class HaulResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'ke' => (int) $this->ke,
            'nama' => $this->nama,
            'tanggal_puncak' => $this->tanggal_puncak?->toDateString(),
            'status' => $this->status,
            'fase_aktif' => $this->fase_aktif,
        ];
    }
}
