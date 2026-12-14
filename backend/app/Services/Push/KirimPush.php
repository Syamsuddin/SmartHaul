<?php

namespace App\Services\Push;

/**
 * Kontrak pengiriman notifikasi dorong (docs/12 § Layanan luar).
 *
 * Layanan luar selalu di balik antarmuka dengan Fake untuk tes: tanpa itu, tes
 * akan menembak FCM sungguhan atau — lebih buruk — dilewati diam-diam.
 */
interface KirimPush
{
    /**
     * @param  array<string, string>  $data  muatan tambahan untuk klien
     */
    public function keTopik(string $topik, string $judul, string $isi, array $data = []): void;
}
