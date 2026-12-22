<?php

namespace App\Services\WhatsApp;

/**
 * Kontrak balasan WhatsApp keluar (docs/12 § Layanan luar).
 *
 * Nomor tujuan tidak pernah ditulis ke log oleh implementasi mana pun (docs/21
 * butir 10) — yang boleh dicatat hanyalah bahwa balasan terkirim.
 */
interface KirimWa
{
    public function balas(string $keNomor, string $teks): bool;
}
