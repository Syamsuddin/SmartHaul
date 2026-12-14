<?php

namespace App\Http\Resources;

use App\Models\KantongParkir;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema KantongParkir pada ../kontrak/openapi.yaml; terisi = proyeksi (docs/16). */
/** @mixin KantongParkir */
class KantongParkirResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'kode' => $this->kode,
            'nama' => $this->nama,
            'zona_stiker_id' => $this->zona_stiker_id,
            'persimpangan_akses_id' => $this->persimpangan_akses_id,
            'geom' => $this->geometri('geom'),
            'titik' => $this->geometri('titik'),
            'jarak_km' => $this->jarak_km,
            'shuttle' => (bool) $this->shuttle,
            'id_tim_induk' => $this->id_tim_induk,
            'kapasitas' => ['bus' => (int) $this->kap_bus, 'r4' => (int) $this->kap_r4, 'r2' => (int) $this->kap_r2],
            'terisi' => ['bus' => (int) $this->terisi_bus, 'r4' => (int) $this->terisi_r4, 'r2' => (int) $this->terisi_r2],
            'persen_terisi' => $this->persenTerisi(),
            'aktif' => (bool) $this->aktif,
        ];
    }
}
