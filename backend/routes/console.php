<?php

use App\Jobs\BangunSnapshotPublik;
use Illuminate\Support\Facades\Schedule;

// Snapshot publik dibangun berkala, bukan per permintaan (docs/08).
Schedule::job(new BangunSnapshotPublik)
    ->everyThirtySeconds()
    ->withoutOverlapping()
    ->name('publik-snapshot');

// Retensi data anak hilang: dihapus sekian hari setelah laporan selesai (docs/21).
Schedule::command('smarthaul:hapus-data-anak')
    ->dailyAt('02:30')
    ->withoutOverlapping()
    ->name('hapus-data-anak');
