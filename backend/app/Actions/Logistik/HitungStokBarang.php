<?php

namespace App\Actions\Logistik;

use App\Models\Barang;
use Illuminate\Support\Facades\DB;

/**
 * Hitung ulang stok satu barang dari seluruh mutasinya (docs/16 § Proyeksi).
 *
 * `stok_cache` hanyalah cache: ia selalu bisa dibangun ulang dari mutasi, dan
 * kejadian menang atas cache. Perintah proyeksi:hitung-ulang memakai aksi ini.
 */
class HitungStokBarang
{
    public function __invoke(Barang $barang): float
    {
        $stok = (float) DB::table('mutasi_logistik')
            ->where('barang_id', $barang->id)
            ->selectRaw("COALESCE(SUM(CASE WHEN arah = 'masuk' THEN jumlah ELSE -jumlah END), 0) as stok")
            ->value('stok');

        $barang->forceFill(['stok_cache' => $stok, 'cache_at' => now()])->save();

        return $stok;
    }
}
