<?php

namespace App\Http\Resources;

use App\Models\Penginapan;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema Penginapan pada ../kontrak/openapi.yaml.
 *
 * Nomor kontak pemilik penginapan ikut dikirim ke peran ber-token karena memang
 * itu gunanya bagi jemaah yang mencari tempat menginap; endpoint publik memakai
 * snapshot, yang tidak memuatnya.
 *
 * @mixin Penginapan
 */
class PenginapanResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'zona_koordinasi_id' => $this->zona_koordinasi_id,
            'nama' => $this->nama,
            'geom' => $this->geometri('geom'),
            'kapasitas' => $this->kapasitas,
            'kategori' => $this->kategori,
            'kontak' => $this->kontak,
            'status' => $this->status,
            'aktif' => (bool) $this->aktif,
        ];
    }
}
