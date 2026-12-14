<?php

namespace App\Http\Resources;

use App\Models\PoskoKesehatan;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Support\Facades\DB;

/**
 * Schema PoskoKesehatan pada ../kontrak/openapi.yaml.
 *
 * Angka kunjungan selalu agregat; tidak ada satu pun field perorangan (docs/21).
 *
 * @mixin PoskoKesehatan
 */
class PoskoKesehatanResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        $hariIni = DB::table('kunjungan_kesehatan')
            ->where('posko_kesehatan_id', $this->id)
            ->whereBetween('jam', [now()->startOfDay(), now()->endOfDay()])
            ->selectRaw('COALESCE(SUM(jumlah), 0) as kunjungan, COALESCE(SUM(dirujuk), 0) as dirujuk')
            ->first();

        return [
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'organisasi_id' => $this->organisasi_id,
            'nama' => $this->nama,
            'geom' => $this->geometri('geom'),
            'nakes' => (int) $this->nakes,
            'ambulans' => (int) $this->ambulans,
            'kunjungan_hari_ini' => (int) ($hariIni->kunjungan ?? 0),
            'dirujuk_hari_ini' => (int) ($hariIni->dirujuk ?? 0),
            'id_tim_induk' => $this->id_tim_induk,
            'aktif' => (bool) $this->aktif,
        ];
    }
}
