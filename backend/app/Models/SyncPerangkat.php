<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/** Perangkat yang menyinkronkan, untuk kartu sinkron di dasbor (docs/07). */
class SyncPerangkat extends Model
{
    use BerkunciUuid;

    protected $table = 'sync_perangkat';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return [
            'terakhir_push_at' => 'immutable_datetime',
            'terakhir_pull_at' => 'immutable_datetime',
            'item_ditolak' => 'integer',
        ];
    }

    /** @return BelongsTo<Pengguna, $this> */
    public function pengguna(): BelongsTo
    {
        return $this->belongsTo(Pengguna::class);
    }
}
