<?php

namespace App\Policies;

use App\Models\Pengguna;
use App\Models\Relawan;

/**
 * Matriks akses docs/05 § relawan. Lingkup baris (koordinator hanya zonanya,
 * relawan hanya dirinya) ditegakkan oleh scopeDalamLingkup; policy ini menjawab
 * "peran ini boleh melakukan aksi ini atas baris ini".
 */
class RelawanPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator', 'relawan'], true);
    }

    public function view(Pengguna $pengguna, Relawan $relawan): bool
    {
        return $this->dalamLingkup($pengguna, $relawan);
    }

    public function create(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true);
    }

    /**
     * Relawan BACA-SAJA atas datanya sendiri (docs/05 baris 20: "B (diri)").
     * Mengizinkan swasunting berarti NIK dan foto KTP yang sudah diverifikasi bisa
     * diganti tanpa ditinjau koordinator (docs/21); koreksi identitas lewat koordinator.
     */
    public function update(Pengguna $pengguna, Relawan $relawan): bool
    {
        return $this->create($pengguna) && $this->dalamLingkup($pengguna, $relawan);
    }

    public function verifikasi(Pengguna $pengguna, Relawan $relawan): bool
    {
        return $this->create($pengguna) && $this->dalamLingkup($pengguna, $relawan);
    }

    public function impor(Pengguna $pengguna): bool
    {
        return $this->create($pengguna);
    }

    /** Relawan boleh mencetak kartunya sendiri (docs/05). */
    public function kartu(Pengguna $pengguna, Relawan $relawan): bool
    {
        if ($pengguna->peran === 'relawan') {
            return $pengguna->relawan_id === $relawan->id;
        }

        return $this->create($pengguna) && $this->dalamLingkup($pengguna, $relawan);
    }

    /** Dokumen identitas: admin dan koordinator lingkupnya saja, dan selalu dicatat. */
    public function dokumen(Pengguna $pengguna, Relawan $relawan): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator'], true)
            && $this->dalamLingkup($pengguna, $relawan);
    }

    /** Field sensitif (nik, alamat, tanggal_lahir) hanya untuk admin & koordinator lingkup. */
    public function lihatDataPribadi(Pengguna $pengguna, Relawan $relawan): bool
    {
        return $this->dokumen($pengguna, $relawan);
    }

    private function dalamLingkup(Pengguna $pengguna, Relawan $relawan): bool
    {
        if ($pengguna->adalahAdmin()) {
            return true;
        }

        return Relawan::query()->dalamLingkup($pengguna)->whereKey($relawan->id)->exists();
    }
}
