<?php

namespace App\Console\Commands;

use App\Actions\Parkir\HitungTerisiKp;
use App\Models\KantongParkir;
use Illuminate\Console\Command;

/**
 * docs/11: hitung ulang proyeksi dari kejadian. Dipakai saat angka cache
 * dicurigai menyimpang; kejadian yang menang, bukan cache (docs/16).
 */
class ProyeksiHitungUlang extends Command
{
    protected $signature = 'proyeksi:hitung-ulang {bagian=semua : kp|stok|porsi|semua}';

    protected $description = 'Hitung ulang proyeksi (terisi KP, stok, porsi) dari tabel kejadian';

    public function handle(HitungTerisiKp $hitungTerisi): int
    {
        $bagian = (string) $this->argument('bagian');

        if (in_array($bagian, ['kp', 'semua'], true)) {
            $jumlah = 0;
            KantongParkir::query()->each(function (KantongParkir $kp) use ($hitungTerisi, &$jumlah) {
                $hitungTerisi($kp);
                $jumlah++;
            });
            $this->info("Terisi kantong parkir dihitung ulang: {$jumlah} KP.");
        }

        // stok (B5) dan porsi (B5) menyusul bersama modulnya.
        if (in_array($bagian, ['stok', 'porsi'], true)) {
            $this->warn("Proyeksi '{$bagian}' belum ada; modulnya dikerjakan pada slice B5.");
        }

        return self::SUCCESS;
    }
}
