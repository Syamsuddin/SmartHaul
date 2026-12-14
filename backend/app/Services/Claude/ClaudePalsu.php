<?php

namespace App\Services\Claude;

/**
 * Pengganti TanyaClaude untuk tes dan pengembangan lokal (docs/13).
 *
 * Jawaban diantrekan oleh tes, jadi tes dapat membuktikan perilaku pada jawaban
 * yang BENAR-BENAR terjadi di lapangan — termasuk layanan yang mati — tanpa
 * sekali pun menembak API berbayar.
 */
class ClaudePalsu implements TanyaClaude
{
    /** @var list<JawabanClaude> */
    private array $antrean = [];

    /** @var list<array{instruksi: string, pesan: string, model: string|null}> */
    public array $panggilan = [];

    public bool $mati = false;

    public function balas(string $teks, int $tokenMasuk = 100, int $tokenKeluar = 50): self
    {
        $this->antrean[] = new JawabanClaude($teks, $tokenMasuk, $tokenKeluar, 'palsu');

        return $this;
    }

    /** @param array<string, mixed> $isi */
    public function balasJson(array $isi, int $tokenMasuk = 100, int $tokenKeluar = 50): self
    {
        return $this->balas((string) json_encode($isi), $tokenMasuk, $tokenKeluar);
    }

    public function matikan(): self
    {
        $this->mati = true;

        return $this;
    }

    public function tanya(
        string $instruksi,
        string $pesan,
        int $maksToken = 0,
        ?string $model = null,
        int $timeoutDetik = 0,
    ): JawabanClaude {
        $this->panggilan[] = ['instruksi' => $instruksi, 'pesan' => $pesan, 'model' => $model];

        if ($this->mati) {
            throw new AiTidakTersedia('ClaudePalsu disetel mati.');
        }

        if ($this->antrean === []) {
            return new JawabanClaude('(jawaban palsu bawaan)', 10, 5, 'palsu');
        }

        return array_shift($this->antrean);
    }
}
