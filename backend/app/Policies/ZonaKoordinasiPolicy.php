<?php

namespace App\Policies;

use App\Models\Pengguna;

/** Matriks akses docs/05 baris 17: zona koordinasi — semua peran baca, tulis admin. */
class ZonaKoordinasiPolicy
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
}
