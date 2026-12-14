<?php

namespace App\Http\Resources;

use App\Models\PesanWa;
use App\Support\Samarkan;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema PesanWa pada ../kontrak/openapi.yaml.
 *
 * Nomor pengirim HANYA keluar dalam bentuk tersamar — kontrak pun hanya mengenal
 * `dari_hp_tersamar`, dan tidak ada peran yang berhak atas nomor utuhnya lewat
 * endpoint ini (docs/21 § Data pribadi).
 *
 * @mixin PesanWa
 */
class PesanWaResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'wa_msg_id' => $this->wa_msg_id,
            'dari_hp_tersamar' => Samarkan::nomor($this->dari_hp),
            'isi' => $this->isi,
            'diterima_at' => $this->diterima_at?->setTimezone(config('app.timezone'))->toIso8601String(),
            'jenis' => $this->jenis,
            'draf_ai' => $this->draf_ai,
            'keyakinan_ai' => $this->keyakinan_ai,
            'status' => $this->status,
            'laporan_id' => $this->laporan_id,
        ];
    }
}
