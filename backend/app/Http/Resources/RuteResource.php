<?php

namespace App\Http\Resources;

use App\Models\Rute;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema Rute pada ../kontrak/openapi.yaml.
 *
 * @mixin Rute
 */
class RuteResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'kode' => $this->kode,
            'nama' => $this->nama,
            'fase' => $this->fase,
            'zona_stiker_id' => $this->zona_stiker_id,
            'dasar_resmi' => $this->dasar_resmi,
            'berlaku_mulai' => $this->berlaku_mulai?->setTimezone(config('app.timezone'))->toIso8601String(),
            'berlaku_selesai' => $this->berlaku_selesai?->setTimezone(config('app.timezone'))->toIso8601String(),
            'jalur' => $this->jalur->map(fn ($ruas) => [
                'urutan' => (int) $ruas->pivot?->urutan,
                'jalur_id' => $ruas->id,
                'kode' => $ruas->kode,
                'arah' => $ruas->pivot?->arah,
            ])->all(),
            // Default '[]' berasal dari basis data, jadi model yang baru dibuat masih null.
            'kp_tujuan' => array_values($this->kp_tujuan ?? []),
        ];
    }
}
