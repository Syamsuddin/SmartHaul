<?php

namespace App\Actions\LaluLintas;

use App\Exceptions\GalatDomain;
use App\Models\Rute;
use Carbon\CarbonImmutable;

/**
 * Dua rute dengan fase dan zona stiker sama tidak boleh berlaku bersamaan
 * (docs/06 § Rute resmi: 409).
 *
 * Kalau dibiarkan, jemaah pemegang stiker yang sama melihat dua jalan resmi yang
 * berbeda untuk fase yang sama, dan tidak ada cara memilih yang benar.
 *
 * Diperiksa di sini, bukan di FormRequest, karena jawabannya 409 sementara
 * FormRequest hanya bisa menjawab 422.
 */
class PastikanRuteTakBeririsan
{
    public function __invoke(
        string $haulId,
        string $fase,
        string $zonaStikerId,
        ?CarbonImmutable $mulai,
        ?CarbonImmutable $selesai,
        ?string $kecualiRuteId = null,
    ): void {
        $beririsan = Rute::query()
            ->where('haul_id', $haulId)
            ->where('fase', $fase)
            ->where('zona_stiker_id', $zonaStikerId)
            ->when($kecualiRuteId !== null, fn ($q) => $q->whereKeyNot($kecualiRuteId))
            // Dua rentang beririsan bila masing-masing mulai sebelum akhir yang lain.
            // Batas kosong berarti tak terbatas pada sisi itu, jadi penyaringnya dilewati.
            ->when($selesai !== null, fn ($q) => $q->where(fn ($w) => $w
                ->whereNull('berlaku_mulai')->orWhere('berlaku_mulai', '<', $selesai)))
            ->when($mulai !== null, fn ($q) => $q->where(fn ($w) => $w
                ->whereNull('berlaku_selesai')->orWhere('berlaku_selesai', '>', $mulai)))
            ->first();

        if ($beririsan !== null) {
            throw GalatDomain::statusTidakSesuai(
                'Sudah ada rute lain untuk fase dan zona stiker ini pada rentang masa berlaku yang beririsan.',
                ['rute_beririsan' => $beririsan->kode],
            );
        }
    }
}
