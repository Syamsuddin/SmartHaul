<?php

namespace App\Http\Controllers\Web;

use App\Actions\Publik\BangunSnapshot;
use App\Http\Controllers\Controller;
use Illuminate\Contracts\View\View;

/**
 * Dua laman publik Blade: intro dan peta (docs/08 § Landing).
 *
 * Keduanya dilayani dari SNAPSHOT yang sama dengan API publik, bukan dari kueri
 * langsung: laman ini yang paling banyak dibuka saat haul, dan satu kueri per
 * pengunjung akan menjatuhkan basis data persis pada puncaknya.
 */
class LamanPublikController extends Controller
{
    public function __construct(private readonly BangunSnapshot $snapshot) {}

    public function landing(): View
    {
        $snapshot = $this->snapshot->terakhir();

        return view('publik.landing', [
            'haul' => is_array($snapshot['haul'] ?? null) ? $snapshot['haul'] : [],
            'kantongParkir' => $snapshot['kantong_parkir'] ?? [],
            'penginapan' => $snapshot['penginapan'] ?? [],
            'fasilitas' => $snapshot['fasilitas_kebersihan'] ?? [],
            'jalurDitutup' => $snapshot['jalur_ditutup'] ?? [],
            'pengumuman' => $snapshot['pengumuman'] ?? [],
            'tautan' => $snapshot['tautan'] ?? [],
        ]);
    }

    public function peta(): View
    {
        // Peta mengambil datanya sendiri dari /api/v1/publik/snapshot di sisi klien,
        // sehingga HTML-nya tetap kecil dan dapat di-cache apa adanya.
        return view('publik.peta');
    }
}
