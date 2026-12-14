<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

/** Laporan kejadian; data_anak dihapus 30 hari setelah selesai (docs/21). */
class Laporan extends Model implements BerGeometri
{
    use BerkunciUuid, PunyaGeometri, SoftDeletes;

    protected $table = 'laporan';

    protected $guarded = [];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return [
            'data_anak' => 'array',
            'dibuat_at' => 'immutable_datetime',
            'ditugaskan_at' => 'immutable_datetime',
            'ditangani_at' => 'immutable_datetime',
            'selesai_at' => 'immutable_datetime',
            'data_anak_dihapus_at' => 'immutable_datetime',
        ];
    }

    public function kolomGeometri(): array
    {
        return ['geom'];
    }

    /**
     * @param  Builder<static>  $q
     * @return Builder<static>
     */
    public function scopeDalamLingkup(Builder $q, Pengguna $pengguna): Builder
    {
        if ($pengguna->peran === 'relawan') {
            return $q->where(fn ($w) => $w->where('relawan_id', $pengguna->relawan_id)
                ->orWhere('dibuat_oleh', $pengguna->id));
        }
        if ($pengguna->peran === 'petugas') {
            return $q->where('dibuat_oleh', $pengguna->id);
        }
        if ($zona = $pengguna->lingkupZonaId()) {
            return $q->whereExists(fn ($sub) => $sub->selectRaw('1')
                ->from('posko')
                ->whereColumn('posko.id', 'laporan.posko_id')
                ->where('posko.zona_koordinasi_id', $zona));
        }

        return $q;
    }
}
