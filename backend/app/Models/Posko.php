<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

/** Pos koordinasi dalam satu zona koordinasi (docs/07). */
class Posko extends Model implements BerGeometri
{
    use BerkunciUuid, PunyaGeometri;

    protected $table = 'posko';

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

    /** @return BelongsTo<ZonaKoordinasi, $this> */
    public function zonaKoordinasi(): BelongsTo
    {
        return $this->belongsTo(ZonaKoordinasi::class);
    }

    /** @return HasMany<Subposko, $this> */
    public function subposko(): HasMany
    {
        return $this->hasMany(Subposko::class);
    }

    /** @return HasMany<Penugasan, $this> */
    public function penugasan(): HasMany
    {
        return $this->hasMany(Penugasan::class);
    }

    /** Batasi ke lingkup pengguna: admin semua, koordinator zonanya (docs/05). */
    /**
     * @param  Builder<static>  $q
     * @return Builder<static>
     */
    public function scopeDalamLingkup(Builder $q, Pengguna $pengguna): Builder
    {
        $zona = $pengguna->lingkupZonaId();

        return $zona ? $q->where('zona_koordinasi_id', $zona) : $q;
    }
}
