# 09 — STACK

| Lapisan | Teknologi | Versi |
|---|---|---|
| Bahasa / framework | PHP, Laravel (API) | ^8.3, ^13.46 |
| Auth | Laravel Sanctum (token per perangkat) | ^4 |
| DB | PostgreSQL + PostGIS; `clickbar/laravel-magellan` untuk tipe geometri | 16, 3.4, ^1 |
| Cache / antrean | Redis; Laravel Horizon | 7, ^5 |
| Uji kontrak | `hotmeteor/spectator` terhadap `../kontrak/openapi.yaml` | ^2 |
| PDF kartu | `barryvdh/laravel-dompdf` + `simplesoftwareio/simple-qrcode` | ^3, ^4 |
| Ekspor xlsx | `maatwebsite/excel` | ^3.1 |
| Push | `kreait/laravel-firebase` | ^5 |
| AI | HTTP langsung ke Claude API (Guzzle), model & batas di `config/ai.php`; SDK resmi bila stabil [TERBUKA] | — |
| WhatsApp | Cloud API v21 lewat Guzzle (`App\Services\WhatsApp`) | — |
| Landing publik | Blade + Leaflet + Leaflet.markercluster (aset lokal di `public/vendor`) | Leaflet ^1.9 |
| Kualitas | Pint, PHPStan (larastan) level 6, PHPUnit | — |

> **Catatan versi (diputuskan 2026-12-14, Mode Pembaruan).** Semula `^11`. Laravel 11 berhenti di 11.57.2 dengan 35 advisori keamanan terbuka yang hanya ditambal di ≥ 12.76/13.46, dan `hotmeteor/spectator` ^2 menuntut `laravel/framework >= 12.0` sehingga uji kontrak docs/13 tidak dapat dijalankan di 11. Pengguna memilih Laravel 13. `laravel/tinker` dilepas dari skeleton karena belum mendukung 13; REPL bukan kebutuhan docs/09.
| Uji beban | k6 (skrip `tests/k6/snapshot.js`) | — |
| Server | Ubuntu 24.04, Nginx 1.24, PHP-FPM, supervisor, certbot | — |

## Teknologi terlarang (+ alasan)
- **Memaparkan kolom akun/pribadi di endpoint publik atau popup peta** — cacat sistem lama; snapshot lewat Resource kolom tampilan + test AntiBocor.
- **Plaintext password/NIK; query mentah tanpa binding; menonaktifkan validasi/Policy/CSRF (Blade)** — keamanan dasar.
- **Blade untuk dasbor/CRUD** — dasbor = paket frontend; Blade hanya landing publik.
- **MySQL** — skema memakai PostGIS; migrasi tidak boleh ditulis "portable" dengan mengorbankan geometri.
- **Kolom angka absolut yang ditimpa untuk stok/terisi/porsi** — harus turunan dari kejadian.
- **Kunci API di luar `.env`, atau dikirim ke klien** — Claude/WA/FCM hanya dari server.
- **Endpoint DELETE data induk; `Model::delete()` pada laporan** — soft delete/nonaktif saja.
- **Memanggil Claude secara sinkron di request** — hanya job antrean (kecuali `/publik/chat` dengan timeout 8 detik dan rate limit).
