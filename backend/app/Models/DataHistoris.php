<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;

/** Metrik haul terdahulu — satu-satunya bahan prediksi (docs/07, F-14). */
class DataHistoris extends Model
{
    use BerkunciUuid;

    protected $table = 'data_historis';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['nilai' => 'float'];
    }
}
