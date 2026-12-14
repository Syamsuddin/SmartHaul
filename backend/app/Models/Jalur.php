<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/** Ruas antara dua persimpangan; arah tidak melekat pada jalur (docs/04). */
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
