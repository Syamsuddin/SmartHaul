<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

/** Zona koordinasi radio Tim Induk — BUKAN zona stiker (docs/04, docs/16). */
class ZonaKoordinasi extends Model
{
    use BerkunciUuid;

    protected $table = 'zona_koordinasi';

    protected $guarded = ['id'];

    /** @return BelongsTo<Haul, $this> */
    public function haul(): BelongsTo
    {
        return $this->belongsTo(Haul::class);
    }

    /** @return HasMany<Posko, $this> */
    public function posko(): HasMany
    {
        return $this->hasMany(Posko::class);
    }
}
