<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Model;

/**
 * Toilet, air wudhu, TPS (docs/07).
 *
 * @property-read CarbonImmutable|null $diperbarui_at
 */
class FasilitasKebersihan extends Model implements BerGeometri
{
    use BerkunciUuid, PunyaGeometri;

    protected $table = 'fasilitas_kebersihan';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['aktif' => 'boolean', 'diperbarui_at' => 'immutable_datetime'];
    }

    public function kolomGeometri(): array
    {
        return ['geom'];
    }
}
