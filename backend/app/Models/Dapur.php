<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Illuminate\Database\Eloquent\Model;

/** Dapur umum; porsi dihitung dari produksi_dapur (docs/07). */
class Dapur extends Model implements BerGeometri
{
    use BerkunciUuid, PunyaGeometri;

    protected $table = 'dapur';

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
