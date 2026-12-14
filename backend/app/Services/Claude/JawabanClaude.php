<?php

namespace App\Services\Claude;

/**
 * Satu jawaban Claude beserta pemakaian tokennya.
 *
 * Token dibawa bersama teks, bukan dihitung ulang di pemanggil: biaya hanya
 * diketahui dari jawaban layanan, dan menebaknya membuat batas harian (docs/21)
 * menjaga angka yang bukan angka sebenarnya.
 */
readonly class JawabanClaude
{
    public function __construct(
        public string $teks,
        public int $tokenMasuk = 0,
        public int $tokenKeluar = 0,
        public ?string $model = null,
    ) {}

    /** @return array<string, mixed>|null JSON pada teks jawaban, bila memang JSON */
    public function sebagaiJson(): ?array
    {
        $teks = trim($this->teks);
        // Model kerap membungkus JSON dalam pagar kode walau diminta tidak.
        if (str_starts_with($teks, '```')) {
            $teks = trim((string) preg_replace('/^```[a-z]*\n?|```$/m', '', $teks));
        }

        $isi = json_decode($teks, true);

        return is_array($isi) ? $isi : null;
    }
}
