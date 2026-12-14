<?php

namespace App\Policies;

use App\Models\Pengguna;

/**
 * Matriks akses docs/05 § kebersihan.
 *
 * Datanya milik admin, tetapi KONDISI boleh diperbarui koordinator, petugas, dan
 * relawan: toilet penuh terlihat oleh siapa pun yang lewat, dan menunggu admin
 * berarti menunggu terlalu lama.
 */
class FasilitasKebersihanPolicy
{
    public function viewAny(Pengguna $pengguna): bool
    {
        return true;
    }

    public function create(Pengguna $pengguna): bool
    {
        return $pengguna->adalahAdmin();
    }

    /** Ubah kondisi: semua peran ber-token. Ubah data induk: hanya admin (dicek di aksi). */
    public function update(Pengguna $pengguna): bool
    {
        return in_array($pengguna->peran, ['admin', 'koordinator', 'petugas', 'relawan'], true);
    }

    public function ubahDataInduk(Pengguna $pengguna): bool
    {
        return $pengguna->adalahAdmin();
    }
}
