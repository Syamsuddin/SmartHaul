<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Model;

/**
 * Prediksi beban per objek (docs/07, F-14). Angkanya STATISTIK dari data_historis;
 * AI hanya boleh menuliskan penjelasan, tidak pernah angkanya (docs/01 § F-14).
 *
 * @property-read CarbonImmutable|null $dihitung_at
 */
class Prediksi extends Model
{
    use BerkunciUuid;

    protected $table = 'prediksi';

    protected $guarded = ['id'];

    public $timestamps = false;

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return [
            'nilai' => 'float',
            'rentang_bawah' => 'float',
            'rentang_atas' => 'float',
            'dihitung_at' => 'immutable_datetime',
        ];
    }
}
