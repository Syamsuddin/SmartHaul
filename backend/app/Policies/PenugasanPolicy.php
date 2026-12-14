<?php

namespace App\Policies;

use App\Models\Pengguna;
use App\Models\Penugasan;

/** Matriks akses docs/05 § penugasan & check-in. */
class PenugasanPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator', 'relawan'], true);
    }

    public function create(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function update(Pengguna $pengguna, Penugasan $penugasan): bool
    {
        if (! $this->create($pengguna)) {
            return false;
        }

        return $pengguna->adalahAdmin()
            || Penugasan::query()->dalamLingkup($pengguna)->whereKey($penugasan->id)->exists();
    }

    /**
     * Check-in dibuktikan oleh QR, bukan oleh peran: petugas gerbang mana pun yang
     * memegang pemindai boleh mencatatnya, dan relawan boleh men-check-in dirinya.
     * Kepemilikan QR-lah yang diperiksa di CatatCheckin.
     */
    public function checkin(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator', 'petugas', 'relawan'], true);
    }
}
