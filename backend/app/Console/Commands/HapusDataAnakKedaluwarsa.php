<?php

namespace App\Console\Commands;

use App\Actions\Laporan\HapusDataAnak;
use Illuminate\Console\Command;

/** Retensi data anak hilang (docs/21). Dijadwalkan harian di routes/console.php. */
class HapusDataAnakKedaluwarsa extends Command
{
    protected $signature = 'smarthaul:hapus-data-anak';

    protected $description = 'Hapus data_anak dan fotonya pada laporan yang selesai melewati masa retensi';

    public function handle(HapusDataAnak $hapus): int
    {
        $jumlah = $hapus();

        $this->info($jumlah === 0
            ? 'Tidak ada laporan yang melewati masa retensi.'
            : "Data anak dihapus dari {$jumlah} laporan.");

        return self::SUCCESS;
    }
}
