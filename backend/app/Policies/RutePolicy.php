<?php

namespace App\Policies;

use App\Models\Pengguna;

/**
 * Matriks akses docs/05 § rute. Rute adalah hasil rapat pihak berwenang, jadi
 * hanya admin Tim Induk yang menuliskannya; peran lain membaca.
 */
class RutePolicy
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

    /** Menyusun ulang urutan ruas mengubah jalan yang ditayangkan ke jemaah. */
    public function susunJalur(Pengguna $pengguna): bool
    {
        return $pengguna->adalahAdmin();
    }
}
