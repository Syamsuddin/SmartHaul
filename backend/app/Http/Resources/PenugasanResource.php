<?php

namespace App\Http\Resources;

use App\Models\Penugasan;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema Penugasan pada ../kontrak/openapi.yaml. */
/** @mixin Penugasan */
class PenugasanResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'relawan_id' => $this->relawan_id,
            'relawan_nama' => $this->relawan->nama_lengkap ?? null,
            'haul_id' => $this->haul_id,
            'posko_id' => $this->posko_id,
            'subposko_id' => $this->subposko_id,
            'lokasi_nama' => $this->posko->nama ?? $this->subposko->nama ?? '-',
            'peran_lapangan' => $this->peran_lapangan,
            'tugas' => $this->tugas,
            'shift_mulai' => $this->shift_mulai?->setTimezone(config('app.timezone'))->toIso8601String(),
            'shift_selesai' => $this->shift_selesai?->setTimezone(config('app.timezone'))->toIso8601String(),
            'tanggal_mulai' => $this->tanggal_mulai?->toDateString(),
            'tanggal_selesai' => $this->tanggal_selesai?->toDateString(),
            'status' => $this->status,
            'checkin_at' => $this->checkin_at?->setTimezone(config('app.timezone'))->toIso8601String(),
            'laporan_id' => $this->laporan_id,
        ];
    }
}
