<?php

namespace App\Policies;

use App\Models\Pengguna;
use App\Models\Prediksi;

/**
 * Prediksi beban (docs/05 § komando). Dibaca admin dan koordinator; perhitungan
 * ulang hanya admin — ia menulis ulang seluruh tabel prediksi satu haul.
 */
class PrediksiPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function view(Pengguna $pengguna, Prediksi $prediksi): bool
    {
        return $this->viewAny($pengguna);
    }

    public function hitung(Pengguna $pengguna): bool
    {
        return $pengguna->adalahAdmin();
    }
}
