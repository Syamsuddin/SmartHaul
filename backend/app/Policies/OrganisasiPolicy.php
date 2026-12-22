<?php

namespace App\Policies;

use App\Models\Organisasi;
use App\Models\Pengguna;

/**
 * Matriks akses docs/05 baris 19: organisasi — admin penuh; koordinator baca
 * (koord-org hanya organisasinya, diputuskan di query); tulis admin (kontrak).
 */
class OrganisasiPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function view(Pengguna $pengguna, Organisasi $organisasi): bool
    {
        if ($pengguna->adalahAdmin()) {
            return true;
        }

        if (! $this->viewAny($pengguna)) {
            return false;
        }

        $org = $pengguna->lingkupOrganisasiId();

        return $org === null || $org === $organisasi->id;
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
