<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Model;

/** Item sync yang ditolak, untuk audit lapangan (docs/07, docs/14). */
class SyncPenolakan extends Model
{
    use BerkunciUuid;

    protected $table = 'sync_penolakan';

    public $timestamps = false;

    protected $guarded = [];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['payload' => 'array', 'waktu' => 'immutable_datetime'];
    }
}
