<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\CarbonImmutable;

/**
 * Pengumuman internal/publik (docs/07). Terbit publik = gerbang manusia (docs/22).
 *
 * @property-read CarbonImmutable|null $terbit_at
 */
class Pengumuman extends Model
{
    use BerkunciUuid;

    protected $table = 'pengumuman';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['terbit_at' => 'immutable_datetime'];
    }
}
