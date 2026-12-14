<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Kejadian kendaraan masuk/keluar kantong parkir (docs/07 § Lalu lintas & parkir).
 * Append-only: terisi KP adalah proyeksi dari tabel ini, bukan sebaliknya (docs/16).
 *
 * @property-read CarbonImmutable $waktu
 */
class MutasiParkir extends Model
{
    use BerkunciUuid;

    protected $table = 'mutasi_parkir';

    public $timestamps = false;

    protected $guarded = [];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['waktu' => 'immutable_datetime', 'created_at' => 'immutable_datetime', 'jumlah' => 'integer'];
    }

    /** @return BelongsTo<KantongParkir, $this> */
    public function kantongParkir(): BelongsTo
    {
        return $this->belongsTo(KantongParkir::class);
    }

    /** @return BelongsTo<ZonaStiker, $this> */
    public function zonaStiker(): BelongsTo
    {
        return $this->belongsTo(ZonaStiker::class);
    }
}
