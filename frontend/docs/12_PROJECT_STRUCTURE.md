# 12 — PROJECT_STRUCTURE

Feature-first; nama fitur mengikuti modul Peta Rancangan. Identifier Dart bahasa Inggris untuk kerangka (`Repository`, `Page`, `Provider`), nama domain Bahasa Indonesia (`KantongParkir`, `catatMutasi`).

```
frontend/
  lib/
    main_{dev,staging,prod}.dart
    app/{app.dart, router.dart, theme/tokens.dart, theme/theme.dart}   # tokens.dart = satu-satunya rumah nilai docs/26
    core/
      auth/{auth_repository.dart, token_storage.dart, dio_interceptors.dart}
      db/{database.dart, tables/*.dart}                                  # drift; antrean_kejadian + data acuan
      sync/{sync_worker.dart, sync_status_provider.dart}
      map/{geo.dart (toLatLng/toPolyline), layers.dart}
      ui/{states/ (EmptyState, LoadingState, ErrorState), widgets/ (GridPencatat, KartuAngka, DialogKonfirmasi, BadgeStatus, FieldFormulir)}
      errors/{api_error.dart, error_text.dart}
    features/
      <modul>/{data/<modul>_repository.dart, domain/*.dart, presentation/{pages/*_page.dart, widgets/*.dart, providers/*.dart}}
      # modul: auth, struktur, relawan, parkir, lalu_lintas, logistik, dapur, laporan, kesehatan, penginapan, kebersihan, komando, pengumuman, ai, sync
  packages/api_client/                 # HASIL CODEGEN — jangan diedit tangan; regen dari kontrak
  test/{unit,widget,golden}/<modul>/    integration_test/
  android/ ios/ web/
```

## Aturan penempatan
- Setiap halaman docs/26 = satu `*_page.dart` di `features/<modul>/presentation/pages`; nama file = nama halaman (snake_case Indonesia).
- Semua kejadian lewat `core/db` tabel `antrean_kejadian` + `SyncWorker`; fitur tidak membuat pengirim sendiri.
- Nilai warna/ukuran/font hanya di `app/theme/tokens.dart`; widget mengambil dari `Theme.of(context)` / `Tokens`.
- Empat state memakai komponen `core/ui/states`; tidak membuat state kosong/gagal lokal per halaman.
- `packages/api_client` berada di `.gitignore`? **Tidak** — di-commit agar build reproducible, tetapi PR yang mengubahnya tanpa bump kontrak ditolak (docs/27).
