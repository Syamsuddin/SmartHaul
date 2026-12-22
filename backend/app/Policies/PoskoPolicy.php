<?php

namespace App\Policies;

use App\Models\Pengguna;
use App\Models\Posko;

/**
 * Matriks akses docs/05 baris 18: posko — admin penuh; koordinator zonanya;
 * petugas & relawan baca. Lingkup daftar ditegakkan scopeDalamLingkup.
 */
class PoskoPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return true;
    }

    public function create(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function update(Pengguna $pengguna, Posko $posko): bool
    {
        if ($pengguna->adalahAdmin()) {
            return true;
        }

        return $this->create($pengguna)
            && $pengguna->lingkupZonaId() !== null
            && $pengguna->lingkupZonaId() === $posko->zona_koordinasi_id;
    }
}
