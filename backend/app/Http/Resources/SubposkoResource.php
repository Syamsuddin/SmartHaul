<?php

namespace App\Http\Resources;

use App\Models\Subposko;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/** Schema Subposko pada ../kontrak/openapi.yaml. */
/** @mixin Subposko */
class SubposkoResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'posko_id' => $this->posko_id,
            'zona_koordinasi_id' => $this->zona_koordinasi_id,
            'nomor' => $this->nomor,
            'nama' => $this->nama,
            'lokasi' => $this->lokasi,
            'geom' => $this->geometri('geom'),
            'frekuensi_radio' => $this->frekuensi_radio,
            'lingkup' => $this->lingkup,
            'luar_daerah' => (bool) $this->luar_daerah,
            'is_posko_terluar' => (bool) $this->is_posko_terluar,
            'boleh_perempuan' => (bool) $this->boleh_perempuan,
            'kecamatan_id' => $this->ref_kecamatan_id,
            'desa_id' => $this->ref_desa_kelurahan_id,
            'keterangan' => $this->keterangan,
            'aktif' => (bool) $this->aktif,
        ];
    }
}
