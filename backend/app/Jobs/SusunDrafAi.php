<?php

namespace App\Jobs;

use App\Actions\Wa\SusunDraf;
use App\Models\PesanWa;
use App\Services\Claude\AiTidakTersedia;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;

/**
 * Susun draf AI untuk satu pesan WA (F-12).
 *
 * AI tidak pernah dipanggil di dalam request webhook: Meta menunggu 200 dalam
 * hitungan detik dan akan mengirim ulang bila tidak dapat — mengubah satu
 * laporan menjadi antrean laporan kembar justru pada jam tersibuk (docs/09).
 */
class SusunDrafAi implements ShouldQueue
{
    use Queueable;

    public int $tries = 3;

    public function __construct(public readonly string $pesanWaId) {}

    public function handle(SusunDraf $susun): void
    {
        $pesan = PesanWa::find($this->pesanWaId);
        if ($pesan === null) {
            return;
        }

        try {
            $susun($pesan);
        } catch (AiTidakTersedia) {
            // Degradasi anggun: pesan tetap `baru` tanpa draf dan petugas mengetik
            // manual. Job TIDAK dilempar ulang — bila kuota harian habis, mencoba
            // lagi hanya membakar antrean tanpa pernah berhasil (docs/08).
        }
    }
}
