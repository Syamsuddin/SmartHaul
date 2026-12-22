<?php

namespace App\Policies;

use App\Models\Pengguna;

/**
 * Matriks akses docs/05 baris 19: pengguna — admin penuh; koordinator hanya akun
 * lingkupnya dan hanya petugas/relawan (aturan rinci di Actions\Struktur).
 */
class PenggunaPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function view(Pengguna $pengguna, Pengguna $target): bool
    {
        return $this->viewAny($pengguna) && $this->dalamLingkup($pengguna, $target);
    }

    public function create(Pengguna $pengguna): bool
    {
        return $this->viewAny($pengguna);
    }

    public function update(Pengguna $pengguna, Pengguna $target): bool
    {
        if (! $this->viewAny($pengguna)) {
            return false;
        }

        if ($pengguna->adalahAdmin()) {
            return true;
        }

        return $this->dalamLingkup($pengguna, $target)
            && in_array($target->peran, ['petugas', 'relawan'], true);
    }

    private function dalamLingkup(Pengguna $pengguna, Pengguna $target): bool
    {
        if ($pengguna->adalahAdmin()) {
            return true;
        }

        return Pengguna::query()->dalamLingkup($pengguna)->whereKey($target->id)->exists();
    }
}
