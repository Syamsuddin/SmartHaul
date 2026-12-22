<?php

namespace App\Policies;

use App\Models\Pengguna;

/** Matriks akses docs/05 baris 41: data historis — admin penuh, koordinator baca. */
class DataHistorisPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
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
