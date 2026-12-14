<?php

namespace App\Services\Claude;

use RuntimeException;

/**
 * AI tidak dapat dipakai saat ini: layanan mati, batas waktu, atau batas biaya
 * harian tercapai. Dipetakan ke 503 `ai_tidak_tersedia` (kontrak /ai/ringkasan,
 * /publik/chat) dan di jalur antrean ditelan menjadi degradasi anggun — modul
 * lain tetap jalan tanpa AI (docs/08).
 */
class AiTidakTersedia extends RuntimeException
{
    public static function batasBiaya(): self
    {
        return new self('Batas biaya AI harian sudah tercapai.');
    }
}
