<?php

namespace App\Actions\Parkir;

use App\Models\KantongParkir;
use Illuminate\Support\Facades\DB;

/**
 * Proyeksi terisi kantong parkir dari kejadian mutasi (docs/04 § Proyeksi, docs/16).
 * Angka ini selalu dapat dihitung ulang; mutasi yang menang bila keduanya berbeda.
 */
class HitungTerisiKp
{
    /** @return array{bus: int, r4: int, r2: int} */
    public function __invoke(KantongParkir $kp): array
    {
        /** @var array<int, object{jenis: string, saldo: int|string}> $baris */
        $baris = DB::table('mutasi_parkir')
            ->where('kantong_parkir_id', $kp->id)
            ->selectRaw("jenis, SUM(CASE WHEN arah = 'masuk' THEN jumlah ELSE -jumlah END) as saldo")
            ->groupBy('jenis')
            ->get()
            ->all();

        $terisi = ['bus' => 0, 'r4' => 0, 'r2' => 0];
        foreach ($baris as $b) {
            $terisi[$b->jenis] = max(0, (int) $b->saldo);
        }

        $kp->forceFill([
            'terisi_bus' => $terisi['bus'],
            'terisi_r4' => $terisi['r4'],
            'terisi_r2' => $terisi['r2'],
            'cache_at' => now(),
        ])->save();

        return $terisi;
    }
}
