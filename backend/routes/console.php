<?php

use App\Jobs\BangunSnapshotPublik;
use Illuminate\Support\Facades\Schedule;

// Snapshot publik dibangun berkala, bukan per permintaan (docs/08).
Schedule::job(new BangunSnapshotPublik)
    ->everyThirtySeconds()
    ->withoutOverlapping()
    ->name('publik-snapshot');
