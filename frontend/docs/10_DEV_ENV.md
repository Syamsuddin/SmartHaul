# 10 — DEV_ENV

## Prasyarat
Flutter ≥ 3.27 (fvm disarankan), Android Studio + SDK 34, Xcode 15 (iOS), Node 20 (Prism, openapi-generator), Java 17 (openapi-generator-cli), Firebase project dev (`google-services.json`, `GoogleService-Info.plist` tidak di repo).

## Setup lokal
1. `fvm install && fvm use`; `flutter pub get`.
2. Hasilkan `packages/api_client` dari kontrak (perintah di `../kontrak/KONTRAK.md`), lalu `dart run build_runner build --delete-conflicting-outputs` untuk drift & riverpod.
3. Jalankan mock: perintah `mock` di docs/11 (port 4010); atau arahkan ke backend lokal `http://localhost:8000/api/v1`.
4. Letakkan berkas Firebase flavor dev; `flutter run --flavor dev --dart-define=API_BASE=http://10.0.2.2:4010` (emulator Android) / `http://localhost:4010` (iOS, web).
5. Verifikasi: layar Pencatat gerbang KP dapat menambah kejadian dalam mode pesawat, dan Status sinkronisasi menampilkan antrean.

## Variabel build (`--dart-define`, nama saja)
`API_BASE`, `FLAVOR`, `SYNC_INTERVAL_SECONDS`, `R2_STEP` (default 5), `TILE_CACHE_MB`, `SENTRY_DSN` [TERBUKA].
Rahasia (sertifikat, keystore, berkas Firebase prod) di luar repo; keystore rilis dipegang Tim Induk.
