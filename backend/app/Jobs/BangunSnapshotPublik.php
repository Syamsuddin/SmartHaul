<?php

namespace App\Jobs;

use App\Actions\Publik\BangunSnapshot;
use Illuminate\Contracts\Cache\LockTimeoutException;
use Illuminate\Contracts\Queue\ShouldBeUnique;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\Cache;
use Throwable;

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

    /**
     * Job ini MENGAMBIL kunci yang sama dengan jalur permintaan.
     *
     * ShouldBeUnique hanya mencegah dua job sejenis berjalan bersamaan; ia tidak
     * tahu apa-apa tentang pembangunan sinkron yang dipicu permintaan publik saat
     * cache kosong. Tanpa kunci bersama ini, pada mulai-dingin atau pemulihan
     * Redis, job berkala dan permintaan jemaah dapat membangun snapshot pada saat
     * yang sama — keduanya memukul PostgreSQL yang sama, tepat ketika ia paling
     * tidak sanggup menerimanya.
     */
    public function handle(BangunSnapshot $bangun): void
    {
        try {
            // block() dengan callback mengambil kunci, menjalankan callback, lalu
            // melepasnya sendiri. Menunggu sampai 10 detik: bila pembangunan lain
            // sedang berjalan, hasilnya sama saja dan job ini tak perlu mengulang.
            Cache::lock(BangunSnapshot::KUNCI_CACHE.':kunci', 60)->block(10, fn () => $bangun());
        } catch (LockTimeoutException) {
            // Pembangunan lain sedang berjalan; snapshotnya akan segar sebentar lagi.
        } catch (Throwable) {
            // Penyimpanan kunci tak dapat dihubungi: snapshot tetap dibangun, karena
            // laman publik tanpa snapshot lebih buruk daripada dua pembangunan.
            $bangun();
        }
    }
}
