<?php

namespace App\Jobs;

use App\Actions\Publik\BangunSnapshot;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;

/** Job berkala pembangun snapshot publik (docs/08, docs/06 § Snapshot publik). */
class BangunSnapshotPublik implements ShouldQueue
{
    use Queueable;

    public int $tries = 3;

    public function handle(BangunSnapshot $bangun): void
    {
        $bangun();
    }
}
