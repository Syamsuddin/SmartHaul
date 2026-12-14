<?php

namespace App\Policies;

use App\Models\Laporan;
use App\Models\Pengguna;

/** Matriks akses docs/05 § laporan: semua peran boleh membuat, penanganan berlingkup. */
class LaporanPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return true;
    }

    public function view(Pengguna $pengguna, Laporan $laporan): bool
    {
        return $this->dalamLingkup($pengguna, $laporan);
    }

    public function create(Pengguna $pengguna): bool
    {
        return true; // docs/05: laporan boleh dibuat semua peran ber-token
    }

    /** Ubah status/prioritas: admin & koordinator lingkup, atau relawan yang ditugaskan. */
    public function update(Pengguna $pengguna, Laporan $laporan): bool
    {
        if ($pengguna->peran === 'relawan') {
            return $laporan->relawan_id === $pengguna->relawan_id;
        }
        if ($pengguna->peran === 'petugas') {
            return false;
        }

        return $this->dalamLingkup($pengguna, $laporan);
    }

    public function tugaskan(Pengguna $pengguna, Laporan $laporan): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true)
            && $this->dalamLingkup($pengguna, $laporan);
    }

    /** pelapor_hp & data_anak: admin, koordinator lingkup, atau relawan yang ditugaskan. */
    public function lihatDataSensitif(Pengguna $pengguna, Laporan $laporan): bool
    {
        if ($pengguna->peran === 'relawan') {
            return $laporan->relawan_id === $pengguna->relawan_id;
        }
        if ($pengguna->peran === 'petugas') {
            return false;
        }

        return $this->dalamLingkup($pengguna, $laporan);
    }

    private function dalamLingkup(Pengguna $pengguna, Laporan $laporan): bool
    {
        if ($pengguna->adalahAdmin()) {
            return true;
        }

        return Laporan::query()->dalamLingkup($pengguna)->whereKey($laporan->id)->exists();
    }
}
