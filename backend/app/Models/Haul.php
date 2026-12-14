<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Support\Carbon;

/**
 * Periode penyelenggaraan (docs/07). Satu haul berstatus aktif (partial unique index).
 *
 * @property-read Carbon|null $tanggal_puncak
 */
class Haul extends Model
{
    use BerkunciUuid;

    protected $table = 'haul';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['tanggal_puncak' => 'date'];
    }

    public static function aktif(): ?self
    {
        return static::where('status', 'aktif')->first();
    }

    /** @return HasMany<ZonaKoordinasi, $this> */
    public function zonaKoordinasi(): HasMany
    {
        return $this->hasMany(ZonaKoordinasi::class);
    }

    /** @return HasMany<ZonaStiker, $this> */
    public function zonaStiker(): HasMany
    {
        return $this->hasMany(ZonaStiker::class);
    }
}
