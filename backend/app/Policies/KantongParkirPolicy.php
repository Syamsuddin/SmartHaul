<?php

namespace App\Policies;

use App\Models\KantongParkir;
use App\Models\Pengguna;

/** Matriks akses docs/05 § kantong parkir: data milik admin, mutasi milik petugas parkir. */
class KantongParkirPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return true; // semua peran ber-token boleh membaca daftar KP
    }

    public function create(Pengguna $pengguna): bool
    {
        return $pengguna->adalahAdmin();
    }

    public function update(Pengguna $pengguna, KantongParkir $kp): bool
    {
        return $pengguna->adalahAdmin();
    }

    /** Mutasi dicatat petugas bermodul parkir, atau admin. */
    public function catatMutasi(Pengguna $pengguna, KantongParkir $kp): bool
    {
        return $pengguna->punyaModul('parkir');
    }

    public function rekap(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }
}
