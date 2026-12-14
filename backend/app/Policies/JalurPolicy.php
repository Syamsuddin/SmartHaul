<?php

namespace App\Policies;

use App\Models\Pengguna;

/**
 * Matriks akses docs/05 § kondisi jalur: data ruas milik admin, tetapi kondisinya
 * boleh dilaporkan koordinator, relawan, dan petugas bermodul persimpangan —
 * merekalah yang berdiri di lapangan dan melihat jalan tertutup.
 */
class JalurPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return true;
    }

    public function create(Pengguna $pengguna): bool
    {
        return $pengguna->adalahAdmin();
    }

    public function update(Pengguna $pengguna): bool
    {
        return $pengguna->adalahAdmin();
    }

    public function laporKondisi(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator', 'relawan'], true)
            || $pengguna->punyaModul('persimpangan');
    }
}
