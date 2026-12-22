<?php

namespace App\Services\Captcha;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Throwable;

/**
 * Verifikasi reCAPTCHA ke Google (keputusan penyedia: pengguna, 2026-12-14).
 *
 * Gagal-tertutup di setiap cabang: tanpa rahasia, saat jaringan putus, saat
 * Google menjawab galat, atau saat skornya di bawah ambang — jawabannya selalu
 * false. Captcha yang "lolos karena tidak dapat diperiksa" bukan captcha.
 */
class RecaptchaGoogle implements VerifikasiCaptcha
{
    public function sah(string $jawaban, ?string $ip = null): bool
    {
        $rahasia = (string) config('captcha.rahasia');
        if ($rahasia === '' || $jawaban === '') {
            Log::warning('Verifikasi captcha gagal: RECAPTCHA_SECRET belum disetel.');

            return false;
        }

        try {
            $respons = Http::asForm()
                ->timeout((int) config('captcha.timeout_detik'))
                ->post((string) config('captcha.endpoint'), array_filter([
                    'secret' => $rahasia,
                    'response' => $jawaban,
                    'remoteip' => $ip,
                ]));
        } catch (Throwable) {
            Log::warning('Verifikasi captcha gagal: layanan tidak dapat dihubungi.');

            return false;
        }

        if ($respons->failed()) {
            Log::warning('Verifikasi captcha gagal.', ['status' => $respons->status()]);

            return false;
        }

        /** @var array<string, mixed> $isi */
        $isi = $respons->json() ?? [];

        if (($isi['success'] ?? false) !== true) {
            return false;
        }

        // v3 menyertakan skor; v2 tidak. Bila tidak ada skor, `success` sudah cukup.
        $skor = $isi['score'] ?? null;
        if ($skor === null) {
            return true;
        }

        return is_numeric($skor) && (float) $skor >= (float) config('captcha.skor_minimal');
    }
}
