<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Kunjungan posko kesehatan — AGREGAT per jam, tanpa nama pasien (docs/21).
 *
 * Data kesehatan perorangan tidak pernah masuk sistem ini: yang dicatat hanya
 * berapa orang datang pada jam berapa, supaya posko terpadu bisa menilai beban
 * tanpa menyimpan rekam medis siapa pun.
 *
 * @property-read CarbonImmutable|null $jam
 */
class KunjunganKesehatan extends Model
{
    use BerkunciUuid;

    protected $table = 'kunjungan_kesehatan';

    public $timestamps = false;

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['jam' => 'immutable_datetime', 'created_at' => 'immutable_datetime'];
    }

    /** @return BelongsTo<PoskoKesehatan, $this> */
    public function poskoKesehatan(): BelongsTo
    {
        return $this->belongsTo(PoskoKesehatan::class);
    }
}
