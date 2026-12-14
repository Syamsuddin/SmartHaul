<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Illuminate\Database\Eloquent\Model;

/** Penginapan jemaah (docs/07). */
class Penginapan extends Model implements BerGeometri
{
    use BerkunciUuid, PunyaGeometri;

    protected $table = 'penginapan';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['aktif' => 'boolean', 'lat' => 'float', 'lng' => 'float'];
    }

    public function kolomGeometri(): array
    {
        return ['geom'];
    }
}
