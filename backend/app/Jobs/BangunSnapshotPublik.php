<?php

namespace App\Jobs;

use App\Actions\Publik\BangunSnapshot;
use Illuminate\Contracts\Queue\ShouldBeUnique;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;

/**
 * Job berkala pembangun snapshot publik (docs/08, docs/06 § Snapshot publik).
 *
 * `withoutOverlapping()` pada penjadwal hanya melindungi PENGANTREAN, bukan
 * eksekusi job ini. Bila satu pembangunan lebih lama dari 30 detik, dua job bisa
 * berjalan bersamaan dan snapshot lama menimpa yang lebih baru. ShouldBeUnique
 * menutup celah itu sampai job selesai.
 */
class BangunSnapshotPublik implements ShouldBeUnique, ShouldQueue
{
    use Queueable;

    public int $tries = 3;

    /** Selama job masih berjalan, job sejenis tidak diantrekan lagi. */
    public int $uniqueFor = 120;

    public function uniqueId(): string
    {
        return BangunSnapshot::KUNCI_CACHE;
    }

    public function handle(BangunSnapshot $bangun): void
    {
        $bangun();
    }
}
