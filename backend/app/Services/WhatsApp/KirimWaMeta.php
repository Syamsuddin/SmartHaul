<?php

namespace App\Services\WhatsApp;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Throwable;

/**
 * Balasan WhatsApp lewat Meta Cloud API (docs/09). Hanya aktif bila `wa.nyata`.
 *
 * Kegagalan tidak dilempar: balasan WA adalah kenyamanan, bukan syarat sahnya
 * laporan. Yang penting pesannya sudah tersimpan dan dapat ditangani petugas.
 */
class KirimWaMeta implements KirimWa
{
    public function balas(string $keNomor, string $teks): bool
    {
        $token = (string) config('wa.access_token');
        $nomorId = (string) config('wa.nomor_id');
        if ($token === '' || $nomorId === '') {
            return false;
        }

        try {
            $respons = Http::withToken($token)->timeout(10)->post(
                rtrim((string) config('wa.endpoint'), '/').'/'.$nomorId.'/messages',
                [
                    'messaging_product' => 'whatsapp',
                    'to' => $keNomor,
                    'type' => 'text',
                    'text' => ['body' => $teks],
                ],
            );
        } catch (Throwable) {
            // Tanpa nomor maupun isi pesan di log (docs/20 butir 10).
            Log::warning('Balasan WA gagal dikirim: koneksi.');

            return false;
        }

        if ($respons->failed()) {
            Log::warning('Balasan WA gagal dikirim.', ['status' => $respons->status()]);

            return false;
        }

        return true;
    }
}
