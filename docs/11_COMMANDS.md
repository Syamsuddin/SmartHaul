# 11 — COMMANDS

Rumah tunggal perintah. Kolom "Dari" = direktori kerja.

## Kontrak & blueprint
| Tujuan | Dari | Perintah |
|---|---|---|
| Validasi blueprint | akar | `bash scripts/validate.sh` |
| Validasi blueprint ↔ kontrak ↔ rute backend | akar | `python3 scripts/validate_terpadu.py` (butuh PyYAML; `--tulis` memperbarui `docs/_KETERLACAKAN.md`) |
| Lint, mock, codegen Dart | akar | `kontrak/KONTRAK.md` § Perintah |

## Backend
| Tujuan | Dari | Perintah |
|---|---|---|
| API lokal | `backend/` | `php artisan serve` |
| Antrean / penjadwal | `backend/` | `php artisan queue:work` · `php artisan schedule:work` |
| Migrasi ⚠️ | `backend/` | `php artisan migrate` (produksi hanya lewat docs/25) |
| Seed Tim Induk | `backend/` | `php artisan db:seed --class=TimIndukSeeder` |
| Seed demo (local/testing saja) | `backend/` | `php artisan db:seed --class=DemoSeeder` |
| Semua tes | `backend/` | `php artisan test` |
| Uji kontrak / anti-kebocoran | `backend/` | `php artisan test --filter=Kontrak` · `--filter=AntiBocor` |
| Tes satu fitur | `backend/` | `php artisan test --filter=<Fitur>` |
| Gaya & analisis | `backend/` | `vendor/bin/pint --test` · `vendor/bin/phpstan analyse` |
| Bangun snapshot | `backend/` | `php artisan publik:snapshot` |
| Hitung ulang proyeksi | `backend/` | `php artisan proyeksi:hitung-ulang {kp\|stok\|porsi\|semua}` |
| Retensi data anak ⚠️ | `backend/` | `php artisan smarthaul:hapus-data-anak` (terjadwal 02:30) |
| Admin pertama (produksi) | `backend/` | `php artisan smarthaul:buat-admin` (interaktif; hanya bila belum ada admin) |
| Uji beban | `backend/` | `k6 run tests/k6/snapshot.js` |

## Frontend (berlaku sejak P2)
| Tujuan | Dari | Perintah |
|---|---|---|
| Codegen drift/riverpod | `frontend/` | `dart run build_runner build --delete-conflicting-outputs` |
| Jalankan dengan mock | `frontend/` | `flutter run --flavor dev --dart-define=API_BASE=http://localhost:4010` |
| Jalankan dasbor web | `frontend/` | `flutter run -d chrome --dart-define=API_BASE=http://localhost:8000/api/v1` |
| Analisis / semua tes | `frontend/` | `flutter analyze` · `flutter test` |
| Tes satu fitur | `frontend/` | `flutter test --name <Fitur>` |
| Uji offline | `frontend/` | `flutter test integration_test/parkir_offline_test.dart -d <device>` |
| Perbarui golden ⚠️ | `frontend/` | `flutter test --update-goldens` (hanya bila token berubah, docs/22) |
| Build | `frontend/` | `flutter build {apk\|ipa\|web} --release --dart-define=API_BASE=<url>`; apk/ipa ditambah `--flavor prod --obfuscate --split-debug-info=<dir>` |
