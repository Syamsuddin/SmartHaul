<?php

namespace App\Models;

use App\Models\Concerns\BerkunciUuid;
use Carbon\CarbonImmutable;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * Ringkasan & rekomendasi AI per lingkup (docs/07, F-13). AI membantu, tidak
 * memutuskan: isinya selalu berupa saran yang masih diputuskan manusia (docs/00).
 *
 * @property-read array<int, array<string, mixed>> $rekomendasi
 * @property-read CarbonImmutable|null $periode_mulai
 * @property-read CarbonImmutable|null $periode_selesai
 * @property-read CarbonImmutable|null $dibuat_at
 */
class RingkasanAi extends Model
{
    use BerkunciUuid;

    protected $table = 'ringkasan_ai';

    protected $guarded = ['id'];

    public $timestamps = false;

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return [
            'rekomendasi' => 'array',
            'periode_mulai' => 'immutable_datetime',
            'periode_selesai' => 'immutable_datetime',
            'dibuat_at' => 'immutable_datetime',
        ];
    }

    /** @return BelongsTo<Haul, $this> */
    public function haul(): BelongsTo
    {
        return $this->belongsTo(Haul::class);
    }

    /**
     * Ringkasan yang boleh dibaca satu pengguna. Ringkasan `semua` adalah bahan
     * komando pusat; koordinator hanya melihat ringkasan lingkupnya sendiri.
     *
     * @param  Builder<static>  $q
     * @return Builder<static>
     */
    public function scopeDalamLingkup(Builder $q, Pengguna $pengguna): Builder
    {
        if ($pengguna->adalahAdmin()) {
            return $q;
        }

        $zona = $pengguna->lingkupZonaId();
        $organisasi = $pengguna->lingkupOrganisasiId();

        if ($zona === null && $organisasi === null) {
            // Gagal-tertutup: tanpa lingkup tidak ada ringkasan yang boleh dibaca.
            return $q->whereRaw('false');
        }

        return $q->where(fn ($w) => $w
            ->when($zona, fn ($t, $z) => $t->orWhere(fn ($o) => $o
                ->where('lingkup', 'zona_koordinasi')->where('lingkup_id', $z)))
            ->when($organisasi, fn ($t, $o2) => $t->orWhere(fn ($o) => $o
                ->where('lingkup', 'organisasi')->where('lingkup_id', $o2))));
    }
}
