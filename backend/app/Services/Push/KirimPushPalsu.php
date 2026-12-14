<?php

namespace App\Services\Push;

/**
 * Pengganti KirimPush untuk tes dan pengembangan lokal (docs/13).
 *
 * Mencatat setiap pengiriman supaya tes bisa membuktikan bahwa notifikasi
 * dikirim SEKALI, bukan nol kali dan bukan berkali-kali — ambang logistik yang
 * memberi tahu berulang kali sama mengganggunya dengan yang diam.
 */
class KirimPushPalsu implements KirimPush
{
    /** @var list<array{topik: string, judul: string, isi: string, data: array<string, string>}> */
    public array $terkirim = [];

    /** @param array<string, string> $data */
    public function keTopik(string $topik, string $judul, string $isi, array $data = []): void
    {
        $this->terkirim[] = ['topik' => $topik, 'judul' => $judul, 'isi' => $isi, 'data' => $data];
    }

    /** @return list<array{topik: string, judul: string, isi: string, data: array<string, string>}> */
    public function keTopikTertentu(string $topik): array
    {
        return array_values(array_filter($this->terkirim, fn ($satu) => $satu['topik'] === $topik));
    }
}
