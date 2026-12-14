<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Model;

/**
 * Jejak biaya tiap panggilan AI (docs/07). Batas harian dibaca dari tabel ini,
 * bukan dari hitungan dalam memori: proses antrean banyak dan hidupnya pendek.
 *
 * @property-read CarbonImmutable|null $waktu
 */
class PemakaianAi extends Model
{
    use BerkunciUuid;

    protected $table = 'pemakaian_ai';

    protected $guarded = ['id'];

    public $timestamps = false;

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['biaya_usd' => 'float', 'waktu' => 'immutable_datetime'];
    }
}
