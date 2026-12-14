<?php

// Verifikasi captcha login dasbor web (docs/21 butir 7, kontrak/KONTRAK.md baris 60).
// Penyedia: reCAPTCHA (keputusan pengguna, 2026-12-14). Rahasia hanya dari .env.

$angka = function (string $kunci, float $bawaan): float {
    $nilai = env($kunci);

    return is_numeric($nilai) ? (float) $nilai : $bawaan;
};

return [
    // Kunci rahasia (server-side). Kunci situs dipakai FE, bukan backend.
    'rahasia' => env('RECAPTCHA_SECRET'),
    'endpoint' => env('RECAPTCHA_ENDPOINT', 'https://www.google.com/recaptcha/api/siteverify'),

    // reCAPTCHA v3 mengembalikan skor 0..1. Di bawah ambang ini dianggap bot.
    // Tidak dipakai oleh v2, yang hanya mengembalikan success tanpa skor.
    'skor_minimal' => $angka('RECAPTCHA_SKOR_MINIMAL', 0.5),

    // Verifikasi sungguhan hanya bila dinyalakan eksplisit; bawaan adalah Fake,
    // supaya tes tidak pernah menembak layanan Google (docs/13, docs/20 butir 5).
    'nyata' => (bool) env('CAPTCHA_NYATA', false),

    'timeout_detik' => (int) $angka('CAPTCHA_TIMEOUT', 5),

    /*
     * Batas laju login bagi klien TANPA captcha (kontrak/KONTRAK.md baris 60:
     * "aplikasi petugas tanpa captcha tetapi throttle lebih ketat").
     *
     * Inilah yang menutup lubang terakhir: header `X-Client` dikendalikan klien,
     * jadi penyerang selalu bisa menghilangkannya untuk melewati captcha. Yang
     * tidak bisa ia hindari adalah membayar harganya — tanpa captcha, batas
     * lajunya lebih ketat. Keduanya tidak dapat dihindari sekaligus.
     */
    'batas_tanpa_captcha_per_menit' => (int) $angka('LOGIN_TANPA_CAPTCHA_PER_MENIT', 3),
    'batas_dengan_captcha_per_menit' => (int) $angka('LOGIN_DENGAN_CAPTCHA_PER_MENIT', 5),
];
