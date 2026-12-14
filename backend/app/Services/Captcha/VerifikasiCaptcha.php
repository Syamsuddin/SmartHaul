<?php

namespace App\Services\Captcha;

/**
 * Kontrak verifikasi captcha (docs/12 § Layanan luar, docs/21 butir 7).
 *
 * Satu-satunya pintu ke penyedia captcha. Mengembalikan boolean, bukan melempar:
 * gagal-tertutup ditegakkan pemanggil, supaya "tidak dapat diverifikasi" dan
 * "terbukti bot" ditangani dengan cara yang sama — ditolak.
 */
interface VerifikasiCaptcha
{
    /**
     * @param  string  $jawaban  token dari widget captcha di peramban
     * @param  string|null  $ip  IP pengirim, bila penyedia memakainya
     */
    public function sah(string $jawaban, ?string $ip = null): bool;
}
