<?php

namespace App\Policies;

use App\Models\Barang;
use App\Models\Pengguna;

/**
 * Matriks akses docs/05 § logistik: data milik admin dan koordinator organisasinya,
 * mutasi milik petugas bermodul logistik.
 */
class BarangPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true) || $pengguna->punyaModul('logistik');
    }

    public function create(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function update(Pengguna $pengguna, Barang $barang): bool
    {
        if ($pengguna->adalahAdmin()) {
            return true;
        }

        $org = $pengguna->lingkupOrganisasiId();

        return $pengguna->peran === 'koordinator' && ($org === null || $barang->organisasi_id === $org);
    }

    /** Mutasi gudang dicatat petugas bermodul logistik, atau admin. */
    public function catatMutasi(Pengguna $pengguna): bool
    {
        return $pengguna->adalahAdmin() || $pengguna->punyaModul('logistik');
    }
}
