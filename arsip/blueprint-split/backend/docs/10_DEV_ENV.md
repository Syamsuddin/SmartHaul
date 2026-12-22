# 10 — DEV_ENV

## Prasyarat
PHP 8.3 + ekstensi (pdo_pgsql, redis, gd, intl, bcmath, sodium), Composer 2, PostgreSQL 16 + PostGIS 3.4, Redis 7, Node 20 (hanya untuk Prism/Redocly), Docker opsional (`docker compose up db redis`).

## Setup lokal
1. `cp .env.example .env` → isi variabel di bawah; `composer install`; `php artisan key:generate`.
2. `createdb smarthaul && psql smarthaul -c "CREATE EXTENSION postgis; CREATE EXTENSION btree_gist; CREATE EXTENSION pgcrypto;"`.
3. Migrasi + seed data Tim Induk dari `../data/` (perintah di docs/11). Seeder menormalkan frekuensi dan menukar lat/lng → `[lng, lat]`.
4. Jalankan server, Horizon, dan scheduler (docs/11). Frontend memakai Prism bila backend belum lengkap (`../kontrak/KONTRAK.md`).
5. Verifikasi: `php artisan test --filter=Kontrak` hijau dan `curl localhost:8000/api/v1/publik/snapshot` berisi 638 titik.

## Variabel `.env` (nama saja)
`APP_URL`, `APP_KEY`, `DB_*` (pgsql), `REDIS_*`, `QUEUE_CONNECTION=redis`, `CACHE_STORE=redis`, `SANCTUM_TOKEN_TTL_DAYS`, `NIK_PEPPER`, `FILESYSTEM_PRIVATE_ROOT`, `SNAPSHOT_INTERVAL_SECONDS`, `WA_PHONE_NUMBER_ID`, `WA_ACCESS_TOKEN`, `WA_APP_SECRET`, `WA_VERIFY_TOKEN`, `RECAPTCHA_SECRET`, `RECAPTCHA_SITE_KEY`, `CAPTCHA_NYATA` (penyedia captcha login web: reCAPTCHA; bawaan `false` = Fake), `ANTHROPIC_API_KEY`, `AI_MODEL_DRAF`, `AI_MODEL_CHAT`, `AI_BIAYA_HARIAN_USD`, `AI_NYATA`, `WA_NYATA` (sakelar layanan berbayar; bawaan `false` = Fake, docs/13), `FIREBASE_CREDENTIALS`, `PUBLIK_CHAT_RATE_PER_MENIT`, `HAUL_AKTIF_FALLBACK_KE`.
Nilai produksi tidak pernah di repo; staging memakai kunci AI terpisah dengan batas lebih kecil.
