<?php

namespace App\Policies;

use App\Models\Pengguna;
use App\Models\Penginapan;

/** Matriks akses docs/05 § penginapan: admin penuh, koordinator sebatas zonanya. */
class PenginapanPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return true;
    }

    public function create(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function update(Pengguna $pengguna, Penginapan $penginapan): bool
    {
        if ($pengguna->adalahAdmin()) {
            return true;
        }

        $zona = $pengguna->lingkupZonaId();

        return $pengguna->peran === 'koordinator'
            && ($zona === null || $penginapan->zona_koordinasi_id === $zona);
    }
}
