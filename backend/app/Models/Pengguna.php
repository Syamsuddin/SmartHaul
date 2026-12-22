<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Laravel\Sanctum\HasApiTokens;

/**
 * Akun pengguna (docs/07 § Struktur & akun). Peran & lingkup: docs/05.
 *
 * @property-read CarbonImmutable|null $last_login_at
 */
class Pengguna extends Authenticatable
{
    use BerkunciUuid, HasApiTokens;

    protected $table = 'pengguna';

    protected $guarded = ['id'];

    protected $hidden = ['password'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return [
            'modul' => 'array',
            'aktif' => 'boolean',
            'password' => 'hashed',
            'last_login_at' => 'immutable_datetime',
        ];
    }

    /** @return BelongsTo<Organisasi, $this> */
    public function organisasi(): BelongsTo
    {
        return $this->belongsTo(Organisasi::class);
    }

    /** @return BelongsTo<ZonaKoordinasi, $this> */
    public function zonaKoordinasi(): BelongsTo
    {
        return $this->belongsTo(ZonaKoordinasi::class);
    }

    /** @return BelongsTo<Relawan, $this> */
    public function relawan(): BelongsTo
    {
        return $this->belongsTo(Relawan::class);
    }

    public function adalahAdmin(): bool
    {
        return $this->peran === 'admin';
    }

    public function punyaModul(string $modul): bool
    {
        return $this->peran === 'admin' || in_array($modul, (array) $this->modul, true);
    }

    /** Koordinator Tim Induk dibatasi zona; koordinator mitra dibatasi organisasi (docs/05). */
    public function lingkupZonaId(): ?string
    {
        return $this->peran === 'koordinator' ? $this->zona_koordinasi_id : null;
    }

    public function lingkupOrganisasiId(): ?string
    {
        return $this->peran === 'koordinator' ? $this->organisasi_id : null;
    }

    /**
     * Lingkup daftar akun (docs/05): admin semua; koordinator hanya akun berlingkup
     * sama. Gagal-tertutup: koordinator tanpa zona maupun organisasi tidak melihat apa pun.
     *
     * @param  Builder<static>  $q
     * @return Builder<static>
     */
    public function scopeDalamLingkup(Builder $q, Pengguna $pengguna): Builder
    {
        if ($pengguna->adalahAdmin()) {
            return $q;
        }
        if ($zona = $pengguna->lingkupZonaId()) {
            return $q->where('zona_koordinasi_id', $zona);
        }
        if ($org = $pengguna->lingkupOrganisasiId()) {
            return $q->where('organisasi_id', $org);
        }

        return $q->whereRaw('false');
    }

    /**
     * @param  Builder<static>  $q
     * @return Builder<static>
     */
    public function scopeAktif(Builder $q): Builder
    {
        return $q->where('aktif', true);
    }
}
