<?php

namespace App\Services\Claude;

/**
 * Kontrak panggilan Claude (docs/12 § Layanan luar).
 *
 * Satu-satunya pintu ke Claude. Memanggilnya dari Action atau Controller lain
 * berarti tes akan menembak layanan berbayar — yang dilarang docs/20 butir 5.
 */
interface TanyaClaude
{
    /**
     * @param  string  $instruksi  system prompt; menetapkan peran dan batas jawaban
     * @param  string  $pesan  isi yang ditanyakan; TIDAK boleh memuat NIK/HP (docs/21)
     * @param  string|null  $model  nama model; null memakai model draf bawaan
     * @param  int  $timeoutDetik  batas waktu panggilan; 0 memakai batas bawaan klien
     *
     * @throws AiTidakTersedia bila layanan mati, kehabisan kuota, atau melampaui batas waktu
     */
    public function tanya(
        string $instruksi,
        string $pesan,
        int $maksToken = 0,
        ?string $model = null,
        int $timeoutDetik = 0,
    ): JawabanClaude;
}
