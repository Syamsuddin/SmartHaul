<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Support\Carbon;

/**
 * Penempatan relawan pada posko/subposko (docs/07).
 *
 * @property-read CarbonImmutable|null $shift_mulai
 * @property-read CarbonImmutable|null $shift_selesai
 * @property-read Carbon|null $tanggal_mulai
 * @property-read Carbon|null $tanggal_selesai
 * @property-read CarbonImmutable|null $checkin_at
 * @property-read Posko|null $posko
 * @property-read Subposko|null $subposko
 * @property-read Relawan|null $relawan
 */
class Penugasan extends Model
{
    use BerkunciUuid;

    protected $table = 'penugasan';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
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

    /** @return BelongsTo<Relawan, $this> */
    public function relawan(): BelongsTo
    {
        return $this->belongsTo(Relawan::class);
    }

    /** @return BelongsTo<Posko, $this> */
    public function posko(): BelongsTo
    {
        return $this->belongsTo(Posko::class);
    }

    /** @return BelongsTo<Subposko, $this> */
    public function subposko(): BelongsTo
    {
        return $this->belongsTo(Subposko::class);
    }

    /**
     * @param  Builder<static>  $q
     * @return Builder<static>
     */
    public function scopeDalamLingkup(Builder $q, Pengguna $pengguna): Builder
    {
        if ($pengguna->peran === 'relawan') {
            return $q->where('penugasan.relawan_id', $pengguna->relawan_id);
        }

        // Petugas bertanda ✗ pada baris penugasan (docs/05). Tanpa cabang ini ia
        // jatuh ke `return $q` di bawah dan /sync/pull mengirimkan SELURUH penugasan
        // beserta nama relawannya — temuan review B1 (T1). Gagal-tertutup.
        if ($pengguna->peran === 'petugas') {
            return $q->whereRaw('false');
        }
        if ($zona = $pengguna->lingkupZonaId()) {
            return $q->whereExists(fn ($sub) => $sub->selectRaw('1')
                ->from('posko')
                ->whereColumn('posko.id', 'penugasan.posko_id')
                ->where('posko.zona_koordinasi_id', $zona));
        }

        // Koordinator organisasi melihat penugasan relawan organisasinya (docs/05).
        if ($org = $pengguna->lingkupOrganisasiId()) {
            return $q->whereExists(fn ($sub) => $sub->selectRaw('1')
                ->from('relawan')
                ->whereColumn('relawan.id', 'penugasan.relawan_id')
                ->where('relawan.organisasi_id', $org));
        }

        if ($pengguna->peran === 'koordinator') {
            return $q->whereRaw('false');
        }

        return $q;
    }
}
