<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema Haul pada ../kontrak/openapi.yaml. */
class HaulResource extends JsonResource
{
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
