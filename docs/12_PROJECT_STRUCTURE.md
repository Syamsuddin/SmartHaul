# 12 — PROJECT_STRUCTURE

Satu monorepo, satu blueprint di akar. Kerangka kode berbahasa Inggris (Controller, Repository, Page); nama domain Bahasa Indonesia (`KantongParkir`, `catatMutasi`); kolom DB dan payload snake_case Indonesia.

```
SmartHaul/
  CLAUDE.md  INDEX.md  docs/  scripts/        # blueprint terpadu
  kontrak/{openapi.yaml, KONTRAK.md}          # satu-satunya sambungan dua sisi
  .github/workflows/ci.yml                    # hanya di akar
  data/                                       # CSV Tim Induk, sumber seeder; jangan disunting
  backend/
    app/
      Actions/<Modul>/<KataKerjaObjek>.php    # satu use-case per kelas
      Http/{Controllers/Api, Controllers/Web, Requests/<Modul>, Resources, Middleware}
      Models/  Policies/  Jobs/  Exports/  Casts/
      Services/{Claude,WhatsApp,Captcha,Push}/   # interface + nyata + *Palsu
      Exceptions/GalatDomain.php              # satu kelas untuk semua galat domain
      Support/{Kejadian,Nik,Samarkan,BatasBiayaAi}.php
      Console/Commands/
    config/{smarthaul,ai,wa,captcha}.php
    database/{migrations,seeders}/
    resources/views/{publik,kartu}/           # satu-satunya Blade
    routes/{api,web,console}.php
    tests/{Feature,Unit/Proyeksi,k6}/
  frontend/                                   # belum ada kode; dibuat di P2
    lib/
      main_{dev,staging,prod}.dart
      app/{app.dart, router.dart, theme/{tokens,theme}.dart}
      core/{auth, db, sync, map, errors, ui/{states,widgets}}
      features/<modul>/{data, domain, presentation/{pages,widgets,providers}}
    packages/api_client/                      # hasil codegen, di-commit, tidak disunting
    test/{unit,widget,golden}/<modul>/  integration_test/
```
Modul frontend: auth, struktur, relawan, parkir, lalu_lintas, logistik, dapur, laporan, kesehatan, penginapan, kebersihan, komando, pengumuman, ai, sync.

## Aturan penempatan — backend
- Logika bisnis hanya di `Actions/` dan `Support/`; Controller ≤ 15 baris per method; Model hanya scope, cast, relasi.
- Semua kejadian lewat `Support\Kejadian::catat`.
- Panggilan layanan luar hanya di `Services/`, disuntikkan lewat interface.
- Nama tes = nama fitur: `ParkirTest`, `LaporanTest`, `RuteTest`, `SyncTest`.

## Aturan penempatan — frontend
- Satu halaman docs/26 = satu `*_page.dart`; nama berkas = nama halaman.
- Kejadian lewat `antrean_kejadian` + `SyncWorker`; fitur tidak punya pengirim sendiri.
- Nilai rupa hanya di `tokens.dart`; empat state hanya dari `core/ui/states`; konversi koordinat hanya di `core/map/geo.dart`.
- `packages/api_client` berubah hanya bila kontrak berubah (docs/27).
