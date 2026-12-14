<?php

// Konfigurasi AI (docs/09 § AI, docs/10 § Variabel, docs/21 § Batas biaya).
// Kunci API hanya dari .env; nilainya tidak pernah ditulis di kode, log, atau respons.

/*
 * Baris .env yang ada tetapi KOSONG (`AI_BIAYA_HARIAN_USD=`) menghasilkan string
 * kosong, dan (float) '' adalah 0.0 — yaitu "batas biaya nol", yang mematikan
 * seluruh fitur AI tanpa satu pun pesan galat yang menjelaskannya. Karena itu
 * nilai kosong dianggap belum disetel, sedangkan 0 yang ditulis sengaja tetap
 * dihormati sebagai "AI dimatikan".
 */
$angka = function (string $kunci, float $bawaan): float {
    $nilai = env($kunci);

    return is_numeric($nilai) ? (float) $nilai : $bawaan;
};

$teks = function (string $kunci, string $bawaan): string {
    $nilai = env($kunci);

    return is_string($nilai) && trim($nilai) !== '' ? trim($nilai) : $bawaan;
};

return [
    'kunci' => env('ANTHROPIC_API_KEY'),
    'endpoint' => $teks('ANTHROPIC_ENDPOINT', 'https://api.anthropic.com/v1/messages'),
    'versi' => $teks('ANTHROPIC_VERSION', '2023-06-01'),

    // Dua model, sesuai docs/10: penyusunan draf/ringkasan/prediksi menuntut
    // penalaran lebih, chatbot publik menuntut jawaban murah dan cepat.
    'model' => [
        'draf' => $teks('AI_MODEL_DRAF', 'claude-sonnet-5-5'),
        'chat' => $teks('AI_MODEL_CHAT', 'claude-haiku-5-5'),
    ],

    'maks_token' => (int) $angka('AI_MAKS_TOKEN', 1024),

    // Batas biaya harian dalam USD. Setelah terlampaui, tiap panggilan dijawab
    // 503 ai_tidak_tersedia dan modul lain tetap berjalan (docs/08).
    'batas_biaya_harian_usd' => $angka('AI_BIAYA_HARIAN_USD', 5.0),

    // Tarif per juta token, dipakai untuk mencatat biaya ke pemakaian_ai.
    'tarif_usd_per_juta' => [
        'masuk' => $angka('AI_TARIF_MASUK', 1.0),
        'keluar' => $angka('AI_TARIF_KELUAR', 5.0),
    ],

    // Claude sungguhan hanya dipakai bila dinyalakan eksplisit; bawaan adalah Fake,
    // supaya tes dan pengembangan lokal tidak pernah menembak layanan berbayar (docs/13).
    'nyata' => (bool) env('AI_NYATA', false),

    // /publik/chat memanggil AI di dalam request; batas waktunya pendek supaya
    // antrean web tidak tertahan oleh layanan luar (docs/09).
    'timeout_chat_detik' => (int) $angka('AI_TIMEOUT_CHAT', 8),

    'chat_per_menit' => (int) $angka('PUBLIK_CHAT_RATE_PER_MENIT', 10),
];
