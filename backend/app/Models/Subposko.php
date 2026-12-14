<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/** Pos turunan di bawah posko induk (docs/07, struktur warisan mHaul). */
class Subposko extends Model implements BerGeometri
{
    use BerkunciUuid, PunyaGeometri;

    protected $table = 'subposko';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return [
            'luar_daerah' => 'boolean',
            'is_posko_terluar' => 'boolean',
            'boleh_perempuan' => 'boolean',
            'aktif' => 'boolean',
            'lat' => 'float',
            'lng' => 'float',
        ];
    }

    public function kolomGeometri(): array
    {
        return ['geom'];
    }

    /** @return BelongsTo<Posko, $this> */
    public function posko(): BelongsTo
    {
        return $this->belongsTo(Posko::class);
    }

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
