<?php

namespace App\Policies;

use App\Models\Pengguna;

/** Matriks akses docs/05 baris 17: haul — semua peran baca, tulis admin. */
class HaulPolicy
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
