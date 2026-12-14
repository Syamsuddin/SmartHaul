<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Barang masuk/keluar — kejadian append-only (docs/04). Stok adalah proyeksi dari
 * tabel ini, bukan angka yang ditimpa.
 *
 * @property-read CarbonImmutable|null $waktu
 */
class MutasiLogistik extends Model
{
    use BerkunciUuid;

    protected $table = 'mutasi_logistik';

    public $timestamps = false;

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['jumlah' => 'float', 'waktu' => 'immutable_datetime', 'created_at' => 'immutable_datetime'];
    }

    /** @return BelongsTo<Barang, $this> */
    public function barang(): BelongsTo
    {
        return $this->belongsTo(Barang::class);
    }
}
