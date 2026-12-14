<?php

namespace App\Jobs;

use App\Actions\Ai\HitungPrediksi;
use App\Models\Haul;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;

/**
 * Hitung ulang prediksi satu haul (F-14, kontrak POST /prediksi → 202).
 *
 * Kecukupan data historis sudah diperiksa di controller supaya pemohon menerima
 * 409 `data_historis_kurang` seketika; job ini hanya menghitung.
 */
class HitungPrediksiHaul implements ShouldQueue
{
    use Queueable;

    public int $tries = 2;

    public function __construct(public readonly string $haulId) {}

    public function handle(HitungPrediksi $hitung): void
    {
        $haul = Haul::find($this->haulId);
        if ($haul === null) {
            return;
        }

        $hitung($haul);
    }
}
