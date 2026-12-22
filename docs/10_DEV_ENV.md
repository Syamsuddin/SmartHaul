# 10 — DEV_ENV

Perintah: docs/11. Versi: docs/09.

## Prasyarat
| Sisi | Butuh |
|---|---|
| Kontrak | Node 20+, Java 17 (openapi-generator) |
| Backend | PHP 8.3 (pdo_pgsql, redis, gd, intl, bcmath, zip, sodium), Composer 2, PostgreSQL 16 + PostGIS 3.4, Redis 7 |
| Frontend | Flutter stabil (fvm disarankan), Android Studio, Xcode (iOS), berkas Firebase flavor dev (tidak di repo) |

## Setup backend (dari `backend/`)
1. `cp .env.example .env`, isi variabel di bawah, `composer install`, `php artisan key:generate`.
2. Buat basis data dan ekstensi `postgis`, `btree_gist`, `pgcrypto`.
3. Migrasi, seed Tim Induk, lalu seed demo.
4. Jalankan API, pekerja antrean, dan penjadwal.
5. **Lulus bila** `php artisan test --filter=Kontrak` hijau dan `/api/v1/publik/snapshot` memuat 638 titik.

## Admin pertama di produksi (G-02)
Seed demo menolak berjalan di luar local/testing, sehingga produksi mulai tanpa akun.
Jalankan `php artisan smarthaul:buat-admin` di server: nama & username ditanyakan,
sandi lewat prompt tersembunyi (minimal 10 karakter, diketik dua kali), tidak pernah
lewat argumen perintah. Perintah menolak berjalan bila sudah ada admin — admin
berikutnya dibuat lewat `POST /api/v1/pengguna` oleh admin yang masuk. Pembuatan
dicatat ke log audit (`buat_admin_pertama`) tanpa sandi.

## Setup frontend (dari `frontend/`, mulai P2)
1. `fvm install`, `flutter pub get`; hasilkan `packages/api_client` dan kode drift/riverpod.
2. Jalankan Prism (port 4010) atau arahkan `API_BASE` ke backend lokal. Emulator Android memakai host `10.0.2.2`.
3. **Lulus bila** dalam mode pesawat Pencatat gerbang KP menambah kejadian dan Status sinkronisasi menampilkannya.

## Variabel `backend/.env` (nama saja)
| Kelompok | Variabel |
|---|---|
| Inti | `APP_URL`, `APP_KEY`, `DB_*`, `DB_TIMEZONE`, `REDIS_*`, `QUEUE_CONNECTION`, `CACHE_STORE`, `HAUL_AKTIF_FALLBACK_KE` |
| Keamanan | `SANCTUM_TOKEN_TTL_DAYS`, `NIK_PEPPER`, `DISK_DOKUMEN`, `FILESYSTEM_PRIVATE_ROOT`, `RETENSI_DATA_ANAK_HARI` |
| Login | `LOGIN_TANPA_CAPTCHA_PER_MENIT`, `LOGIN_DENGAN_CAPTCHA_PER_MENIT`, `RECAPTCHA_SECRET`, `RECAPTCHA_SITE_KEY`, `RECAPTCHA_SKOR_MINIMAL`, `CAPTCHA_TIMEOUT` |
| Publik | `SNAPSHOT_INTERVAL_SECONDS`, `PUBLIK_CHAT_RATE_PER_MENIT` |
| AI | `ANTHROPIC_API_KEY`, `AI_MODEL_DRAF`, `AI_MODEL_CHAT`, `AI_MAKS_TOKEN`, `AI_TIMEOUT_CHAT`, `AI_BIAYA_HARIAN_USD`, `AI_TARIF_MASUK`, `AI_TARIF_KELUAR` |
| WhatsApp | `WA_PHONE_NUMBER_ID`, `WA_ACCESS_TOKEN`, `WA_APP_SECRET`, `WA_VERIFY_TOKEN` |
| Push | `FCM_ENDPOINT`, `FCM_KUNCI` (akan digantikan `FIREBASE_CREDENTIALS`, docs/03 G-08) |
| Sakelar layanan nyata | `AI_NYATA`, `WA_NYATA`, `PUSH_NYATA`, `CAPTCHA_NYATA`; bawaan `false` = layanan palsu |

## Variabel build frontend (`--dart-define`)
`API_BASE`, `FLAVOR`, `SYNC_INTERVAL_SECONDS`, `R2_STEP` (bawaan 5), `TILE_URL`, `TILE_CACHE_MB`.

Nilai produksi, keystore, sertifikat, dan berkas Firebase tidak pernah di repo. Staging memakai kunci AI terpisah dengan batas biaya lebih kecil.
