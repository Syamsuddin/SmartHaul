<?php

namespace App\Models;

use App\Models\Concerns\BerGeometri;
use App\Models\Concerns\BerkunciUuid;
use App\Models\Concerns\PunyaGeometri;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/** Kantong parkir; terisi_* adalah PROYEKSI dari mutasi_parkir (docs/04, docs/16). */
class KantongParkir extends Model implements BerGeometri
{
    use BerkunciUuid, PunyaGeometri;

    protected $table = 'kantong_parkir';

    protected $guarded = ['id'];

    /** @return array<string, mixed> */
    protected function casts(): array
    {
        return ['shuttle' => 'boolean', 'aktif' => 'boolean', 'jarak_km' => 'float', 'cache_at' => 'immutable_datetime'];
    }

    public function kolomGeometri(): array
    {
        return ['titik', 'geom'];
    }

    /** @return BelongsTo<ZonaStiker, $this> */
    public function zonaStiker(): BelongsTo
    {
        return $this->belongsTo(ZonaStiker::class);
    }

    /** Status publik dari persentase terisi (docs/23 § F-10). */
    public function status(): string
    {
        $kap = $this->kap_bus + $this->kap_r4 + $this->kap_r2;
        if ($kap <= 0) {
            return 'tersedia';
        }
        $persen = $this->persenTerisi();

        return match (true) {
            $persen >= 100 => 'penuh',
            $persen >= 75 => 'hampir_penuh',
            default => 'tersedia',
        };
    }

    public function persenTerisi(): int
    {
        $kap = $this->kap_bus + $this->kap_r4 + $this->kap_r2;
        if ($kap <= 0) {
            return 0;
        }
        $terisi = $this->terisi_bus + $this->terisi_r4 + $this->terisi_r2;

        return (int) min(100, round($terisi / $kap * 100));
    }
}
