<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/** Penempatan relawan pada posko/subposko (docs/07). */
class Penugasan extends Model
{
    use BerkunciUuid;

    protected $table = 'penugasan';

    protected $guarded = ['id'];

    protected function casts(): array
    {
        return [
            'shift_mulai' => 'immutable_datetime',
            'shift_selesai' => 'immutable_datetime',
            'tanggal_mulai' => 'date',
            'tanggal_selesai' => 'date',
            'checkin_at' => 'immutable_datetime',
        ];
    }

    public function relawan(): BelongsTo
    {
        return $this->belongsTo(Relawan::class);
    }

    public function posko(): BelongsTo
    {
        return $this->belongsTo(Posko::class);
    }

    public function subposko(): BelongsTo
    {
        return $this->belongsTo(Subposko::class);
    }

    public function scopeDalamLingkup(Builder $q, Pengguna $pengguna): Builder
    {
        if ($pengguna->peran === 'relawan') {
            return $q->where('penugasan.relawan_id', $pengguna->relawan_id);
        }
        if ($zona = $pengguna->lingkupZonaId()) {
            return $q->whereExists(fn ($sub) => $sub->selectRaw('1')
                ->from('posko')
                ->whereColumn('posko.id', 'penugasan.posko_id')
                ->where('posko.zona_koordinasi_id', $zona));
        }

        return $q;
    }
}
