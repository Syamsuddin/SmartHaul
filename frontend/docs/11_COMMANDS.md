# 11 — COMMANDS

Dijalankan dari `frontend/`. Codegen kontrak: `../kontrak/KONTRAK.md` (rumah tunggal).

| Tujuan | Perintah |
|---|---|
| Mock API dari kontrak | `npx @stoplight/prism-cli@5 mock ../kontrak/openapi.yaml -p 4010` |
| Regen client API | lihat `../kontrak/KONTRAK.md` § Perintah (Codegen FE) |
| Codegen drift/riverpod | `dart run build_runner build --delete-conflicting-outputs` |
| Jalankan (dev, mock) | `flutter run --flavor dev --dart-define=API_BASE=http://localhost:4010` |
| Jalankan web (dasbor) | `flutter run -d chrome --dart-define=API_BASE=http://localhost:8000/api/v1` |
| Semua tes | `flutter test` |
| Tes satu fitur | `flutter test --name <Fitur>` (nama grup = fitur Peta Rancangan: `Parkir`, `Laporan`, `Sync`, `Relawan`…) |
| Integration test offline | `flutter test integration_test/parkir_offline_test.dart -d <device>` |
| Golden | `flutter test --update-goldens test/golden` (hanya saat token berubah, lewat docs/22) |
| Analisis | `flutter analyze` |
| Build Android | `flutter build apk --release --flavor prod --dart-define=API_BASE=https://api.smarthaul.timinduksekumpul.com/api/v1` |
| Build iOS | `flutter build ipa --release --flavor prod --dart-define=API_BASE=…` |
| Build web | `flutter build web --release --dart-define=API_BASE=…` |
