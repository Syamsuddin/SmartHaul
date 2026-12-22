<?php

namespace App\Policies;

use App\Models\Pengguna;
use App\Models\Subposko;

/**
 * Matriks akses docs/05 baris 18: subposko — admin penuh; koordinator zonanya;
 * petugas & relawan baca. subposko.zona_koordinasi_id nullable (docs/07), maka
 * lingkup diperiksa lewat posko induk agar gagal-tertutup.
 */
class SubposkoPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return true;
    }

    public function create(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function update(Pengguna $pengguna, Subposko $subposko): bool
    {
        if ($pengguna->adalahAdmin()) {
            return true;
        }

        $zona = $pengguna->lingkupZonaId();

        return $this->create($pengguna)
            && $zona !== null
            && $subposko->posko?->zona_koordinasi_id === $zona;
    }
}
