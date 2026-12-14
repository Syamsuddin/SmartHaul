<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

/**
 * Verifikasi `X-Hub-Signature-256` webhook Meta (docs/21 § Webhook WA).
 *
 * Ditegakkan sebagai middleware, bukan di dalam controller: tanda tangan harus
 * diperiksa SEBELUM badan permintaan disentuh logika apa pun. Tanpa ini siapa
 * saja yang tahu URL-nya bisa menyuntikkan "laporan anak hilang" ke antrean AI.
 */
class VerifikasiTandaTanganWa
{
    /** Batas 1 MB sesuai docs/21; badan lebih besar ditolak tanpa dibaca sebagai JSON. */
    private const MAKS_BYTE = 1_048_576;

    public function handle(Request $request, Closure $next): Response
    {
        $rahasia = (string) config('wa.app_secret');
        $badan = $request->getContent();

        if (strlen($badan) > self::MAKS_BYTE) {
            return $this->tolak('Badan webhook melebihi batas.');
        }

        // Tanpa rahasia, webhook TIDAK dibuka diam-diam: gagal-tertutup (docs/21).
        if ($rahasia === '') {
            return $this->tolak('Verifikasi webhook belum dikonfigurasi.');
        }

        $dikirim = (string) $request->header('X-Hub-Signature-256', '');
        $harusnya = 'sha256='.hash_hmac('sha256', $badan, $rahasia);

        if ($dikirim === '' || ! hash_equals($harusnya, $dikirim)) {
            return $this->tolak('Tanda tangan webhook tidak sah.');
        }

        return $next($request);
    }

    private function tolak(string $pesan): Response
    {
        return response()->json(['error' => ['code' => 'tanda_tangan_tidak_sah', 'message' => $pesan]], 403);
    }
}
