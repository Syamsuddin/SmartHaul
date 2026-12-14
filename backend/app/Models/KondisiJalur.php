<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Laporan kondisi satu ruas jalur — kejadian append-only (docs/04, docs/07).
 * Status jalur tidak pernah di-update; ia dibaca dari kejadian terakhir.
 *
 * @property-read CarbonImmutable|null $waktu
 */
class KondisiJalur extends Model
{
    use BerkunciUuid;

    protected $table = 'kondisi_jalur';

    public $timestamps = false;

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['waktu' => 'immutable_datetime', 'created_at' => 'immutable_datetime'];
    }

    /** @return BelongsTo<Jalur, $this> */
    public function jalur(): BelongsTo
    {
        return $this->belongsTo(Jalur::class);
    }
}
