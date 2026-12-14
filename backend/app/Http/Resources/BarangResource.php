<?php

namespace App\Http\Resources;

use App\Models\Barang;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema Barang pada ../kontrak/openapi.yaml.
 *
 * `stok` adalah proyeksi dari mutasi, bukan angka yang pernah ditimpa (docs/20).
 *
 * @mixin Barang
 */
class BarangResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'organisasi_id' => $this->organisasi_id,
            'nama' => $this->nama,
            'kategori' => $this->kategori,
            'satuan' => $this->satuan,
            'kebutuhan' => $this->kebutuhan,
            'ambang_min' => $this->ambang_min,
            'stok' => (float) $this->stok_cache,
            'di_bawah_ambang' => $this->diBawahAmbang(),
            'aktif' => (bool) $this->aktif,
        ];
    }
}
