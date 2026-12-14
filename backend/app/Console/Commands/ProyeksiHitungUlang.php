<?php

namespace App\Console\Commands;

use App\Actions\Logistik\HitungStokBarang;
use App\Actions\Parkir\HitungTerisiKp;
use App\Models\Barang;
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

    public const BAGIAN = ['kp', 'stok', 'porsi', 'semua'];

    public function handle(HitungTerisiKp $hitungTerisi, HitungStokBarang $hitungStok): int
    {
        $bagian = (string) $this->argument('bagian');

        // Bagian yang tak dikenal dulu lolos tanpa menghitung apa pun dan tetap
        // melaporkan SUKSES — kabar palsu justru pada saat pemulihan data.
        if (! in_array($bagian, self::BAGIAN, true)) {
            $this->error("Bagian '{$bagian}' tidak dikenal. Pilih: ".implode(', ', self::BAGIAN).'.');

            return self::FAILURE;
        }

        if (in_array($bagian, ['kp', 'semua'], true)) {
            $jumlah = 0;
            KantongParkir::query()->each(function (KantongParkir $kp) use ($hitungTerisi, &$jumlah) {
                $hitungTerisi($kp);
                $jumlah++;
            });
            $this->info("Terisi kantong parkir dihitung ulang: {$jumlah} KP.");
        }

        if (in_array($bagian, ['stok', 'semua'], true)) {
            $jumlah = 0;
            Barang::query()->each(function (Barang $barang) use ($hitungStok, &$jumlah) {
                $hitungStok($barang);
                $jumlah++;
            });
            $this->info("Stok barang dihitung ulang: {$jumlah} barang.");
        }

        // Porsi dapur dihitung saat dibaca, bukan disimpan sebagai kolom, jadi tak ada
        // proyeksi yang perlu dibangun ulang untuknya (lihat HitungPorsiDapur).
        if ($bagian === 'porsi') {
            $this->warn('Porsi dapur dihitung saat dibaca; tidak ada cache yang perlu dihitung ulang.');
        }

        return self::SUCCESS;
    }
}
