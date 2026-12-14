<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Warna stiker kendaraan per haul — BUKAN zona koordinasi (docs/04, docs/16).
 *
 * jsonb tidak menjamin bentuk list: kunci bisa saja bukan 0..n, jadi pemanggil menormalkan.
 *
 * @property-read array<array-key, string> $cakupan_asal
 */
class ZonaStiker extends Model
{
    use BerkunciUuid;

    protected $table = 'zona_stiker';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['cakupan_asal' => 'array'];
    }

    /** @return BelongsTo<Haul, $this> */
    public function haul(): BelongsTo
    {
        return $this->belongsTo(Haul::class);
    }
}
