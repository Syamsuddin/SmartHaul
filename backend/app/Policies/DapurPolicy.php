<?php

namespace App\Policies;

use App\Models\Pengguna;

/** Matriks akses docs/05 § dapur. */
class DapurPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return true;
    }

    public function create(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function update(Pengguna $pengguna): bool
    {
        return $this->create($pengguna);
    }

    public function catatProduksi(Pengguna $pengguna): bool
    {
        return $pengguna->adalahAdmin() || $pengguna->punyaModul('dapur');
    }
}
