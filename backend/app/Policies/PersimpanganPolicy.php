<?php

namespace App\Policies;

use App\Models\Pengguna;

/** Matriks akses docs/05: data induk lalu lintas ditulis admin, dibaca semua peran. */
class PersimpanganPolicy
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
