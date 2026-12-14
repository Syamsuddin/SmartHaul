<?php

namespace App\Support;

/**
 * Penyamaran data pribadi sebelum teks meninggalkan sistem (docs/21 butir § Data
 * pribadi, docs/20 butir 10).
 *
 * Dipakai di dua tempat yang sama pentingnya: isi pesan WA yang dikirim ke Claude,
 * dan nomor pengirim yang ditampilkan di API. Jemaah menulis NIK dan nomor HP di
 * dalam pesan tanpa diminta; menyerahkannya apa adanya ke layanan luar berarti
 * membocorkannya walau kolomnya sendiri tidak pernah dikirim.
 */
class Samarkan
{
    /** Nomor HP ditampilkan empat digit terakhir saja. */
    public static function nomor(?string $nomor): ?string
    {
        if ($nomor === null || $nomor === '') {
            return null;
        }

        $angka = preg_replace('/\D/', '', $nomor) ?? '';

        return strlen($angka) <= 4 ? '****' : '****'.substr($angka, -4);
    }

    /**
     * Ganti deretan angka panjang (NIK 16 digit, nomor HP 9–15 digit) dengan
     * penanda. Angka pendek — jumlah orang, usia anak, nomor posko — dibiarkan
     * karena justru itulah isi laporannya.
     */
    public static function teks(string $teks): string
    {
        return (string) preg_replace('/\d[\d\s.-]{7,}\d/', '[nomor disamarkan]', $teks);
    }
}
