<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;

/** Mitra (Polres, Dishub, Dinkes) atau kontingen luar daerah (docs/04, docs/07). */
class Organisasi extends Model
{
    use BerkunciUuid;

    protected $table = 'organisasi';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['aktif' => 'boolean'];
    }
}
