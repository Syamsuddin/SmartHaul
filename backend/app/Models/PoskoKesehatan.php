<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Illuminate\Database\Eloquent\Model;

/** Posko kesehatan; kunjungan dicatat agregat tanpa identitas pasien (docs/07, docs/21). */
class PoskoKesehatan extends Model implements BerGeometri
{
    use BerkunciUuid, PunyaGeometri;

    protected $table = 'posko_kesehatan';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['aktif' => 'boolean'];
    }

    public function kolomGeometri(): array
    {
        return ['geom'];
    }
}
