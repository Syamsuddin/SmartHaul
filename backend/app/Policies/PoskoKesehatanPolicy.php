<?php

namespace App\Policies;

use App\Models\Pengguna;

/**
 * Matriks akses docs/05 § posko kesehatan: datanya dibaca semua peran ber-token,
 * tetapi kunjungan hanya dicatat petugas bermodul kesehatan — koordinator pun
 * tidak, karena angkanya berasal dari meja pendaftaran posko.
 */
class PoskoKesehatanPolicy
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

    public function catatKunjungan(Pengguna $pengguna): bool
    {
        return $pengguna->adalahAdmin() || $pengguna->punyaModul('kesehatan');
    }
}
