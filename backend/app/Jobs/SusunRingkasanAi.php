<?php

namespace App\Jobs;

use App\Actions\Ai\SusunRingkasan;
use App\Models\RingkasanAi;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;

/** Susun isi satu ringkasan AI yang sudah berstatus `antre` (F-13). */
class SusunRingkasanAi implements ShouldQueue
{
    use Queueable;

    public int $tries = 2;

    public function __construct(public readonly string $ringkasanId) {}

    public function handle(SusunRingkasan $susun): void
    {
        $ringkasan = RingkasanAi::find($this->ringkasanId);
        if ($ringkasan === null) {
            return;
        }

        // AiTidakTersedia sudah ditangani di dalam Action menjadi status `gagal`,
        // yang memang itulah yang harus dilihat pemohon saat mem-poll GET.
        $susun($ringkasan);
    }
}
