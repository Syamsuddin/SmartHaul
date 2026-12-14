<?php

namespace App\Policies;

use App\Models\Pengguna;
use App\Models\PesanWa;

/**
 * Kotak masuk WhatsApp (docs/05 § laporan).
 *
 * Isi pesan jemaah adalah data pribadi, dan draf AI kerap memuat nama serta ciri
 * anak. Karena itu kotak masuk ini bukan milik semua pemegang token: hanya admin,
 * koordinator, dan petugas bermodul `laporan` yang memang bertugas memverifikasi.
 */
class PesanWaPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        if ($pengguna->peran === 'relawan') {
            return false;
        }

        return $pengguna->punyaModul('laporan');
    }

    public function view(Pengguna $pengguna, PesanWa $pesan): bool
    {
        return $this->viewAny($pengguna);
    }

    /** Verifikasi draf menjadi laporan — gerbang manusia F-12 (docs/06). */
    public function jadikanLaporan(Pengguna $pengguna, PesanWa $pesan): bool
    {
        return $this->viewAny($pengguna);
    }
}
