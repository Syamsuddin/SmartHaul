<?php

namespace App\Http\Resources;

use App\Models\FasilitasKebersihan;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

/**
 * Schema FasilitasKebersihan pada ../kontrak/openapi.yaml.
 *
 * @mixin FasilitasKebersihan
 */
class FasilitasKebersihanResource extends JsonResource
{
    /**
     * `diperbarui_at` DIHILANGKAN selama fasilitas belum pernah dilaporkan: pada
     * schema-nya field itu `string` tanpa `nullable`, dan "belum pernah diperbarui"
     * memang keadaan tidak ada, bukan nilai null (pola yang sama dipakai snapshot).
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return array_filter([
            'id' => $this->id,
            'haul_id' => $this->haul_id,
            'jenis' => $this->jenis,
            'nama' => $this->nama,
            'geom' => $this->geometri('geom'),
            'kondisi' => $this->kondisi,
            'diperbarui_at' => $this->diperbarui_at?->setTimezone(config('app.timezone'))->toIso8601String(),
            'aktif' => (bool) $this->aktif,
        ], fn ($nilai) => $nilai !== null);
    }
}
