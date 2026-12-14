<?php

// Nilai konfigurasi SmartHaul. env() hanya boleh dipanggil dari berkas config:
// setelah `config:cache`, env() di luar sini mengembalikan null (docs/21, larastan).
return [
    // Nomor haul yang dipakai seeder bila belum ada haul aktif (docs/10).
    'haul_aktif_fallback_ke' => (int) env('HAUL_AKTIF_FALLBACK_KE', 23),

    // Pepper untuk nik_hash (docs/21). Mengubahnya memerlukan migrasi ulang hash.
    'nik_pepper' => env('NIK_PEPPER'),

    'snapshot_interval_detik' => (int) env('SNAPSHOT_INTERVAL_SECONDS', 30),
];
