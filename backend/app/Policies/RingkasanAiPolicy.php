<?php

namespace App\Policies;

use App\Models\Pengguna;
use App\Models\RingkasanAi;

/**
 * Ringkasan & rekomendasi AI (docs/05 § komando).
 *
 * Ringkasan memadatkan seluruh dasbor menjadi teks, jadi aksesnya disamakan
 * dengan akses dasbor: membuka teksnya lebih longgar sama saja membocorkan
 * angkanya lewat pintu belakang.
 */
class RingkasanAiPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function view(Pengguna $pengguna, RingkasanAi $ringkasan): bool
    {
        return $this->viewAny($pengguna);
    }

    public function create(Pengguna $pengguna): bool
    {
        return $this->viewAny($pengguna);
    }
}
