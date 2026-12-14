<?php

namespace App\Console\Commands;

use App\Actions\Publik\BangunSnapshot;
use Illuminate\Console\Command;

/** docs/11: bangun snapshot publik manual. */
class PublikSnapshot extends Command
{
    protected $signature = 'publik:snapshot';

    protected $description = 'Bangun ulang snapshot publik dan simpan ke cache';

    public function handle(BangunSnapshot $bangun): int
    {
        $snapshot = $bangun();

        $this->info(sprintf(
            'Snapshot dibangun: %d kantong parkir, %d titik, %d pengumuman.',
            count($snapshot['kantong_parkir']),
            count($snapshot['titik']['features']),
            count($snapshot['pengumuman']),
        ));

        return self::SUCCESS;
    }
}
