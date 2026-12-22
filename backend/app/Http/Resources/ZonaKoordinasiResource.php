<?php

namespace App\Http\Resources;

use App\Models\ZonaKoordinasi;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema ZonaKoordinasi pada ../kontrak/openapi.yaml. */
/** @mixin ZonaKoordinasi */
class ZonaKoordinasiResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'nomor' => (int) $this->nomor,
            'nama' => $this->nama,
            'frekuensi_radio' => $this->frekuensi_radio,
            'area' => $this->area,
            'keterangan' => $this->keterangan,
            'jumlah_posko' => (int) ($this->posko_count ?? 0),
        ];
    }
}
