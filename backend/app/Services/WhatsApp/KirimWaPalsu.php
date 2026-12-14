<?php

namespace App\Services\WhatsApp;

/** Pengganti KirimWa untuk tes (docs/13). */
class KirimWaPalsu implements KirimWa
{
    /** @var list<array{ke: string, teks: string}> */
    public array $terkirim = [];

    public bool $gagal = false;

    public function balas(string $keNomor, string $teks): bool
    {
        if ($this->gagal) {
            return false;
        }

        $this->terkirim[] = ['ke' => $keNomor, 'teks' => $teks];

        return true;
    }
}
