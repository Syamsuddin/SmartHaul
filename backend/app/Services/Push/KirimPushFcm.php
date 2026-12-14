<?php

namespace App\Services\Push;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Throwable;

/**
 * Pengiriman nyata lewat FCM HTTP v1 (docs/09).
 *
 * Kegagalan push tidak boleh menjatuhkan aksi domain yang memicunya: stok yang
 * sudah benar tidak layak dibatalkan hanya karena notifikasinya gagal terkirim.
 * Karena itu galat dicatat, bukan dilempar. Isi pesan tidak pernah masuk log
 * (docs/20); hanya topik dan kode status.
 */
class KirimPushFcm implements KirimPush
{
    /** @param array<string, string> $data */
    public function keTopik(string $topik, string $judul, string $isi, array $data = []): void
    {
        $endpoint = (string) config('smarthaul.push.endpoint');
        $kunci = (string) config('smarthaul.push.kunci');

        if ($endpoint === '' || $kunci === '') {
            Log::warning('push dilewati: endpoint atau kunci FCM belum dikonfigurasi', ['topik' => $topik]);

            return;
        }

        try {
            $respons = Http::withToken($kunci)->timeout(5)->post($endpoint, [
                'message' => [
                    'topic' => $topik,
                    'notification' => ['title' => $judul, 'body' => $isi],
                    'data' => $data,
                ],
            ]);

            if ($respons->failed()) {
                Log::warning('push gagal', ['topik' => $topik, 'status' => $respons->status()]);
            }
        } catch (Throwable $e) {
            Log::warning('push galat', ['topik' => $topik, 'galat' => $e::class]);
        }
    }
}
