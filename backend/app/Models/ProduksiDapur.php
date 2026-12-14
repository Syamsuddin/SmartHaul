<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Porsi dimasak & disalurkan — kejadian append-only (docs/04).
 *
 * @property-read CarbonImmutable|null $waktu
 */
class ProduksiDapur extends Model
{
    use BerkunciUuid;

    protected $table = 'produksi_dapur';

    public $timestamps = false;

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['waktu' => 'immutable_datetime', 'created_at' => 'immutable_datetime'];
    }

    /** @return BelongsTo<Dapur, $this> */
    public function dapur(): BelongsTo
    {
        return $this->belongsTo(Dapur::class);
    }
}
