<?php

namespace App\Models;

use App\Casts\NikTerenkripsi;
use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Support\Carbon;

/**
 * Relawan; NIK terenkripsi dan foto di disk privat (docs/07, docs/21).
 *
 * @property-read CarbonImmutable|null $persetujuan_at
 * @property-read CarbonImmutable|null $verifikasi_at
 * @property-read Carbon|null $tanggal_lahir
 * @property-read array<array-key, string> $keahlian
 * @property-read Penugasan|null $penugasanAktif
 */
class Relawan extends Model
{
    use BerkunciUuid;

    protected $table = 'relawan';

    protected $guarded = ['id'];

    protected $hidden = ['nik', 'nik_hash'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return [
            'keahlian' => 'array',
            'tanggal_lahir' => 'date',
            'persetujuan_at' => 'immutable_datetime',
            'verifikasi_at' => 'immutable_datetime',
            'nik' => NikTerenkripsi::class,
        ];
    }

    /** @return HasMany<Penugasan, $this> */
    public function penugasan(): HasMany
    {
        return $this->hasMany(Penugasan::class);
    }

    /**
     * Penugasan yang sedang berjalan; dipakai kartu dan check-in.
     *
     * Sengaja TIDAK memakai latestOfMany/ofMany: keduanya menambah pemecah seri
     * MAX(id) pada kunci utama, dan PostgreSQL tidak punya max(uuid), sehingga
     * kuerinya gagal saat dijalankan. Urutan terbaru dipakai sebagai gantinya.
     *
     * @return HasOne<Penugasan, $this>
     */
    public function penugasanAktif(): HasOne
    {
        return $this->hasOne(Penugasan::class)
            ->where('status', 'aktif')
            ->orderByDesc('created_at');
    }

    /** @return BelongsTo<Organisasi, $this> */
    public function organisasi(): BelongsTo
    {
        return $this->belongsTo(Organisasi::class);
    }

    /** Relawan terlihat oleh koordinator lewat penugasan di zonanya (docs/05). */
    /**
     * @param  Builder<static>  $q
     * @return Builder<static>
     */
    public function scopeDalamLingkup(Builder $q, Pengguna $pengguna): Builder
    {
        if ($pengguna->peran === 'relawan') {
            return $q->whereKey($pengguna->relawan_id);
        }
        if ($zona = $pengguna->lingkupZonaId()) {
            return $q->whereExists(fn ($sub) => $sub->selectRaw('1')
                ->from('penugasan')
                ->join('posko', 'posko.id', '=', 'penugasan.posko_id')
                ->whereColumn('penugasan.relawan_id', 'relawan.id')
                ->where('posko.zona_koordinasi_id', $zona));
        }
        if ($org = $pengguna->lingkupOrganisasiId()) {
            return $q->where('relawan.organisasi_id', $org);
        }

        if ($pengguna->peran === 'koordinator') {
            return $q->whereRaw('false');
        }

        return $q;
    }
}
