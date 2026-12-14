<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Database\Eloquent\Relations\Pivot;

/**
 * Ruas antara dua persimpangan; arah tidak melekat pada jalur (docs/04).
 *
 * @property-read string $p_awal_id
 * @property-read string $p_akhir_id
 * @property-read Pivot|null $pivot
 * @property-read KondisiJalur|null $kondisiTerakhir
 */
class Jalur extends Model implements BerGeometri
{
    use BerkunciUuid, PunyaGeometri;

    protected $table = 'jalur';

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

    /**
     * Kejadian kondisi terbaru ruas ini; status jalur adalah proyeksi dari sini.
     *
     * Tidak memakai latestOfMany: pemecah seri MAX(id) gagal pada kunci UUID di
     * PostgreSQL (lihat landmine _MANIFEST.json).
     *
     * @return HasOne<KondisiJalur, $this>
     */
    public function kondisiTerakhir(): HasOne
    {
        return $this->hasOne(KondisiJalur::class)->orderByDesc('waktu');
    }

    /** @return HasMany<KondisiJalur, $this> */
    public function kondisi(): HasMany
    {
        return $this->hasMany(KondisiJalur::class);
    }

    /** @return BelongsTo<Persimpangan, $this> */
    public function pAwal(): BelongsTo
    {
        return $this->belongsTo(Persimpangan::class, 'p_awal_id');
    }

    /** @return BelongsTo<Persimpangan, $this> */
    public function pAkhir(): BelongsTo
    {
        return $this->belongsTo(Persimpangan::class, 'p_akhir_id');
    }
}
