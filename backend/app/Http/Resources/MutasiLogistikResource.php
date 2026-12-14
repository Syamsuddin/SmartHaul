<?php

namespace App\Http\Resources;

use App\Models\MutasiLogistik;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema MutasiLogistik pada ../kontrak/openapi.yaml.
 *
 * @mixin MutasiLogistik
 */
class MutasiLogistikResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'barang_id' => $this->barang_id,
            'arah' => $this->arah,
            'jumlah' => (float) $this->jumlah,
            'sumber_donatur' => $this->sumber_donatur,
            'tujuan' => $this->tujuan,
            'client_uuid' => $this->client_uuid,
            'waktu' => $this->waktu?->setTimezone(config('app.timezone'))->toIso8601String(),
            'pengguna_id' => $this->pengguna_id,
        ];
    }
}
