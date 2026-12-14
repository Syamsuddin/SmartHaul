<?php

// Nilai konfigurasi SmartHaul. env() hanya boleh dipanggil dari berkas config:
// setelah `config:cache`, env() di luar sini mengembalikan null (docs/21, larastan).
return [
    // Nomor haul yang dipakai seeder bila belum ada haul aktif (docs/10).
    'haul_aktif_fallback_ke' => (int) env('HAUL_AKTIF_FALLBACK_KE', 23),

    // Pepper untuk nik_hash (docs/21). Mengubahnya memerlukan migrasi ulang hash.
    'nik_pepper' => env('NIK_PEPPER'),

    'snapshot_interval_detik' => (int) env('SNAPSHOT_INTERVAL_SECONDS', 30),

    // Dokumen pribadi relawan (pas foto, foto KTP) — disk ini TIDAK boleh dilayani publik.
    'disk_dokumen' => env('DISK_DOKUMEN', 'local'),

    // Notifikasi dorong (docs/09). Kunci TIDAK pernah ditulis di kode (docs/21).
    'push' => [
        'endpoint' => env('FCM_ENDPOINT', ''),
        'kunci' => env('FCM_KUNCI', ''),
        // Palsu dipakai saat tes dan pengembangan lokal; FCM sungguhan hanya bila diaktifkan.
        'nyata' => (bool) env('PUSH_NYATA', false),
    ],

    // Retensi data_anak pada laporan anak hilang setelah laporan selesai (docs/21).
    'retensi_data_anak_hari' => (int) env('RETENSI_DATA_ANAK_HARI', 30),
];
