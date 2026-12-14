<?php

namespace App\Services\Claude;

use Illuminate\Http\Client\ConnectionException;
use Illuminate\Support\Facades\Http;
use Throwable;

/**
 * Klien Claude sungguhan (docs/09 § AI). Hanya aktif bila `ai.nyata` dinyalakan.
 *
 * Setiap kegagalan — jaringan, 429, 5xx, batas waktu — dijadikan AiTidakTersedia
 * yang satu macam, supaya pemanggil hanya perlu menangani satu kegagalan dan
 * tidak pernah menampakkan isi balasan layanan luar ke pengguna (docs/14).
 */
class KlienClaude implements TanyaClaude
{
    public function __construct(private readonly int $timeoutDetik = 30) {}

    public function tanya(
        string $instruksi,
        string $pesan,
        int $maksToken = 0,
        ?string $model = null,
        int $timeoutDetik = 0,
    ): JawabanClaude {
        $kunci = (string) config('ai.kunci');
        if ($kunci === '') {
            throw new AiTidakTersedia('ANTHROPIC_API_KEY belum disetel.');
        }

        $model = $model ?? (string) config('ai.model.draf');

        try {
            $respons = Http::withHeaders([
                'x-api-key' => $kunci,
                'anthropic-version' => (string) config('ai.versi'),
            ])
                ->timeout($timeoutDetik > 0 ? $timeoutDetik : $this->timeoutDetik)
                ->post((string) config('ai.endpoint'), [
                    'model' => $model,
                    'max_tokens' => $maksToken > 0 ? $maksToken : (int) config('ai.maks_token'),
                    'system' => $instruksi,
                    'messages' => [['role' => 'user', 'content' => $pesan]],
                ]);
        } catch (ConnectionException $e) {
            throw new AiTidakTersedia('Layanan AI tidak dapat dihubungi.', 0, $e);
        } catch (Throwable $e) {
            throw new AiTidakTersedia('Panggilan AI gagal.', 0, $e);
        }

        if ($respons->failed()) {
            // Status saja; badan respons layanan luar tidak ikut ke log (docs/21).
            throw new AiTidakTersedia('Layanan AI menjawab status '.$respons->status().'.');
        }

        /** @var array<string, mixed> $isi */
        $isi = $respons->json() ?? [];

        return new JawabanClaude(
            teks: $this->teks($isi),
            tokenMasuk: (int) data_get($isi, 'usage.input_tokens', 0),
            tokenKeluar: (int) data_get($isi, 'usage.output_tokens', 0),
            model: (string) data_get($isi, 'model', $model),
        );
    }

    /** @param array<string, mixed> $isi */
    private function teks(array $isi): string
    {
        $blok = data_get($isi, 'content', []);
        if (! is_array($blok)) {
            return '';
        }

        $teks = array_map(
            fn ($satu) => is_array($satu) && ($satu['type'] ?? null) === 'text' ? (string) ($satu['text'] ?? '') : '',
            $blok,
        );

        return trim(implode('', $teks));
    }
}
