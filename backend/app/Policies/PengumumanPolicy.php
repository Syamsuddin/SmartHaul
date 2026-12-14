<?php

namespace App\Policies;

use App\Models\Pengguna;
use App\Models\Pengumuman;

/**
 * Matriks akses docs/05 § pengumuman.
 *
 * Pengumuman internal boleh dibuat admin dan koordinator sebatas lingkupnya.
 * Pengumuman PUBLIK hanya admin: ia terbaca jemaah di luar sistem dan tidak bisa
 * benar-benar ditarik kembali (docs/22 § gerbang manusia).
 */
class PengumumanPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return $pengguna->peran !== 'petugas';
    }

    /**
     * Dasbor dan rekap: admin dan koordinator (lingkupnya ditegakkan tiap kueri).
     * Petugas dan relawan tidak melihat angka agregat lintas modul (docs/05).
     */
    public function lihatDasbor(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function create(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    public function update(Pengguna $pengguna, Pengumuman $pengumuman): bool
    {
        return $this->create($pengguna) && $this->dalamLingkup($pengguna, $pengumuman);
    }

    /** Terbitkan: sasaran publik admin saja; sisanya admin atau koordinator lingkupnya. */
    public function terbitkan(Pengguna $pengguna, Pengumuman $pengumuman): bool
    {
        if ($pengumuman->sasaran === 'publik') {
            return $pengguna->adalahAdmin();
        }

        return $this->update($pengguna, $pengumuman);
    }

    private function dalamLingkup(Pengguna $pengguna, Pengumuman $pengumuman): bool
    {
        if ($pengguna->adalahAdmin()) {
            return true;
        }

        return match ($pengumuman->sasaran) {
            'zona_koordinasi' => $pengumuman->sasaran_id !== null
                && $pengumuman->sasaran_id === $pengguna->lingkupZonaId(),
            'organisasi' => $pengumuman->sasaran_id !== null
                && $pengumuman->sasaran_id === $pengguna->lingkupOrganisasiId(),
            // 'publik' dan 'semua_petugas' melampaui lingkup koordinator mana pun.
            default => false,
        };
    }
}
