<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Illuminate\Database\Eloquent\Model;

/** Titik sambung jalur utama; sebagian gerbang wilayah (docs/04). */
class Persimpangan extends Model implements BerGeometri
{
    use BerkunciUuid, PunyaGeometri;

    protected $table = 'persimpangan';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['gerbang_wilayah' => 'boolean', 'aktif' => 'boolean'];
    }

    public function kolomGeometri(): array
    {
        return ['geom'];
    }
}
