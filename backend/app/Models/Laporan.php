<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

/**
 * Laporan kejadian; data_anak dihapus 30 hari setelah selesai (docs/21).
 *
 * @property-read array<string, mixed>|null $data_anak
 * @property-read CarbonImmutable|null $dibuat_at
 * @property-read CarbonImmutable|null $ditugaskan_at
 * @property-read CarbonImmutable|null $ditangani_at
 * @property-read CarbonImmutable|null $selesai_at
 * @property-read CarbonImmutable|null $data_anak_dihapus_at
 */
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

        // Koordinator mitra/kontingen berlingkup ORGANISASI, bukan zona. Tanpa cabang ini
        // lingkupZonaId() mereka null dan kuerinya lolos tanpa batas sama sekali — ia akan
        // melihat seluruh laporan, termasuk pelapor_hp dan data_anak.
        if ($org = $pengguna->lingkupOrganisasiId()) {
            return $q->whereExists(fn ($sub) => $sub->selectRaw('1')
                ->from('relawan')
                ->whereColumn('relawan.id', 'laporan.relawan_id')
                ->where('relawan.organisasi_id', $org));
        }

        // Gagal-tertutup: koordinator tanpa zona maupun organisasi tidak berlingkup apa pun.
        if ($pengguna->peran === 'koordinator') {
            return $q->whereRaw('false');
        }

        return $q;
    }
}
