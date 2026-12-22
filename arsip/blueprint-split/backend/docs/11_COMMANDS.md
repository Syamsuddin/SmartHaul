# 11 — COMMANDS

Semua dokumen lain merujuk ke sini. Dijalankan dari `backend/`.

| Tujuan | Perintah |
|---|---|
| Jalankan API lokal | `php artisan serve` (http://localhost:8000) |
| Antrean / scheduler | `php artisan horizon` · `php artisan schedule:work` |
| Migrasi ⚠️ | `php artisan migrate` (produksi: `--force`, hanya lewat docs/25) |
| Seed data Tim Induk | `php artisan db:seed --class=TimIndukSeeder` (membaca `../data/*.csv`) |
| Seed demo | `php artisan db:seed --class=DemoSeeder` (haul aktif, zona stiker 2026, 3 KP, akun per peran) |
| Semua tes | `php artisan test` |
| Uji kontrak | `php artisan test --filter=Kontrak` |
| Uji anti-kebocoran | `php artisan test --filter=AntiBocor` |
| Tes satu fitur | `php artisan test --filter=<Fitur>` (nama kelas: `tests/Feature/<Fitur>Test.php`) |
| Lint & analisis | `vendor/bin/pint --test` · `vendor/bin/phpstan analyse` (larastan hanya terpasang di CI bila jaringan lokal memblokir GitHub) |
| Bangun snapshot publik manual | `php artisan publik:snapshot` |
| Hitung ulang proyeksi | `php artisan proyeksi:hitung-ulang {kp|stok|porsi|semua}` |
| Hapus data anak jatuh tempo (dry-run) | `php artisan privasi:hapus-data-anak --dry-run` |
| Uji beban snapshot | `k6 run tests/k6/snapshot.js` |
| Lint kontrak | `npx @redocly/cli@1 lint ../kontrak/openapi.yaml` |
| Deploy | `bash deploy/deploy.sh <tag>` (berurutan sesuai docs/25) |
