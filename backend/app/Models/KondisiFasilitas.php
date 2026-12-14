<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Laporan kondisi satu fasilitas kebersihan — kejadian append-only (docs/04).
 *
 * @property-read CarbonImmutable|null $waktu
 */
class KondisiFasilitas extends Model
{
    use BerkunciUuid;

    protected $table = 'kondisi_fasilitas';

    public $timestamps = false;

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['waktu' => 'immutable_datetime', 'created_at' => 'immutable_datetime'];
    }

    /** @return BelongsTo<FasilitasKebersihan, $this> */
    public function fasilitas(): BelongsTo
    {
        return $this->belongsTo(FasilitasKebersihan::class, 'fasilitas_id');
    }
}
