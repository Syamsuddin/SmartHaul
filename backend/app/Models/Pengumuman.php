<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;

/**
 * Pengumuman internal/publik (docs/07). Terbit publik = gerbang manusia (docs/22).
 *
 * @property-read CarbonImmutable|null $terbit_at
 */
class Pengumuman extends Model
{
    use BerkunciUuid;

    protected $table = 'pengumuman';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['terbit_at' => 'immutable_datetime'];
    }

    /**
     * Pengumuman yang boleh dibaca satu pengguna (docs/05).
     *
     * Relawan hanya membaca yang sudah TERBIT; draf adalah bahan kerja koordinator
     * dan belum tentu jadi. Koordinator melihat draf lingkupnya sendiri.
     *
     * @param  Builder<static>  $q
     * @return Builder<static>
     */
    public function scopeDalamLingkup(Builder $q, Pengguna $pengguna): Builder
    {
        if ($pengguna->adalahAdmin()) {
            return $q;
        }

        if ($pengguna->peran === 'relawan') {
            return $q->where('status', 'terbit')->whereIn('sasaran', ['publik', 'semua_petugas']);
        }

        $zona = $pengguna->lingkupZonaId();
        $organisasi = $pengguna->lingkupOrganisasiId();

        return $q->where(fn ($w) => $w
            ->where(fn ($t) => $t->where('status', 'terbit')->whereIn('sasaran', ['publik', 'semua_petugas']))
            ->when($zona, fn ($t, $z) => $t->orWhere(fn ($o) => $o
                ->where('sasaran', 'zona_koordinasi')->where('sasaran_id', $z)))
            ->when($organisasi, fn ($t, $o2) => $t->orWhere(fn ($o) => $o
                ->where('sasaran', 'organisasi')->where('sasaran_id', $o2))));
    }
}
