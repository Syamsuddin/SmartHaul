<?php

namespace App\Services\Captcha;

/**
 * Pengganti VerifikasiCaptcha untuk tes dan pengembangan lokal (docs/13).
 *
 * Bawaannya MENERIMA, supaya tes login yang tidak sedang menguji captcha tidak
 * perlu tahu apa-apa tentangnya. Tes yang memang menguji captcha memanggil
 * tolak() lebih dulu.
 */
class CaptchaPalsu implements VerifikasiCaptcha
{
    private bool $jawab = true;

    /** @var list<array{jawaban: string, ip: string|null}> */
    public array $diperiksa = [];

    public function tolak(): self
    {
        $this->jawab = false;

        return $this;
    }

    public function terima(): self
    {
        $this->jawab = true;

        return $this;
    }

    public function sah(string $jawaban, ?string $ip = null): bool
    {
        $this->diperiksa[] = ['jawaban' => $jawaban, 'ip' => $ip];

        return $this->jawab;
    }
}
