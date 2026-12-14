<?php

namespace App\Support;

use RuntimeException;

/**
 * Satu-satunya rumah penanganan NIK (docs/21 § Data pribadi).
 *
 * NIK disimpan terenkripsi (cast `encrypted` pada model) sehingga tidak bisa
 * dicari. Pencarian duplikat memakai `nik_hash`: HMAC-SHA256 dengan pepper dari
 * konfigurasi, bukan hash telanjang, agar daftar 16 digit tidak bisa ditebak
 * ulang dari dump basis data.
 */
class Nik
{
    /** Kembalikan hash pencarian; melempar bila pepper belum dikonfigurasi. */
    public static function hash(string $nik): string
    {
        $pepper = config('smarthaul.nik_pepper');

        if (! is_string($pepper) || $pepper === '') {
            throw new RuntimeException(
                'NIK_PEPPER belum diisi. Tanpa pepper, nik_hash bisa ditebak ulang dari dump basis data. '
                .'Isi NIK_PEPPER di .env lalu jalankan `php artisan config:clear`.'
            );
        }

        return hash_hmac('sha256', self::normalkan($nik), $pepper);
    }

    /**
     * 4 digit terakhir untuk tampilan (docs/21).
     *
     * Awalan selalu empat bintang, persis contoh `****1234` pada schema Relawan di
     * ../kontrak/openapi.yaml — bukan satu bintang per digit, yang akan membocorkan
     * panjang nomor tanpa menambah guna.
     */
    public static function samarkan(?string $nik): ?string
    {
        if ($nik === null || $nik === '') {
            return null;
        }
        $nik = self::normalkan($nik);

        return '****'.substr($nik, -4);
    }

    /** Buang spasi dan pemisah yang kerap ikut tersalin dari formulir kertas. */
    public static function normalkan(string $nik): string
    {
        return preg_replace('/\D/', '', $nik) ?? '';
    }
}
