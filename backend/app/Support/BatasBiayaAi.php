<?php

namespace App\Support;

use App\Models\PemakaianAi;
use App\Services\Claude\AiTidakTersedia;
use App\Services\Claude\JawabanClaude;
use App\Services\Claude\TanyaClaude;

/**
 * Gerbang biaya AI (docs/21 § Batas biaya). Setiap panggilan Claude melewati
 * kelas ini: kuota diperiksa SEBELUM panggilan, pemakaian dicatat SESUDAHNYA.
 *
 * Dibuat sebagai pembungkus, bukan sekadar pemeriksa yang harus diingat
 * pemanggil: gerbang yang bisa dilewati dengan cara lupa bukan gerbang. Pemanggil
 * mana pun yang menyuntik TanyaClaude langsung akan terlihat di review karena
 * satu-satunya binding yang dipakai Action adalah kelas ini.
 */
class BatasBiayaAi
{
    public function __construct(private readonly TanyaClaude $claude) {}

    /**
     * @param  string  $fitur  draf_wa|ringkasan|prediksi|chat — kolom pemakaian_ai.fitur
     *
     * @throws AiTidakTersedia
     */
    public function tanya(string $fitur, string $instruksi, string $pesan, int $maksToken = 0): JawabanClaude
    {
        if ($this->biayaHariIni() >= $this->batas()) {
            throw AiTidakTersedia::batasBiaya();
        }

        $jawaban = $this->claude->tanya(
            $instruksi,
            $pesan,
            $maksToken,
            $this->model($fitur),
            // Hanya chat yang berjalan di dalam request; batas waktunya pendek supaya
            // antrean web tidak tertahan layanan luar (docs/09).
            $fitur === 'chat' ? (int) config('ai.timeout_chat_detik') : 0,
        );

        PemakaianAi::create([
            'fitur' => $fitur,
            'model' => $jawaban->model,
            'token_masuk' => $jawaban->tokenMasuk,
            'token_keluar' => $jawaban->tokenKeluar,
            'biaya_usd' => $this->biaya($jawaban),
        ]);

        return $jawaban;
    }

    /**
     * Chatbot publik memakai model termurah; draf, ringkasan, dan prediksi memakai
     * model penalaran (docs/10 § AI_MODEL_DRAF, AI_MODEL_CHAT).
     */
    private function model(string $fitur): string
    {
        return (string) config($fitur === 'chat' ? 'ai.model.chat' : 'ai.model.draf');
    }

    public function biayaHariIni(): float
    {
        return (float) PemakaianAi::query()
            ->where('waktu', '>=', now()->startOfDay())
            ->sum('biaya_usd');
    }

    public function batas(): float
    {
        return (float) config('ai.batas_biaya_harian_usd');
    }

    private function biaya(JawabanClaude $jawaban): float
    {
        /** @var array{masuk: float, keluar: float} $tarif */
        $tarif = config('ai.tarif_usd_per_juta');

        return round(
            $jawaban->tokenMasuk / 1_000_000 * $tarif['masuk']
            + $jawaban->tokenKeluar / 1_000_000 * $tarif['keluar'],
            5,
        );
    }
}
