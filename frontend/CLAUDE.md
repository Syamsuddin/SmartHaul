# CLAUDE.md

File ini selalu aktif. Untuk hal di luar ini → buka INDEX.md.

## Proyek
SmartHaul (frontend) — aplikasi Flutter offline-first (Android, iOS, web dasbor) untuk petugas, relawan, koordinator, dan admin Tim Induk Sekumpul; mengonsumsi kontrak API; halaman publik jemaah bukan di sini. Detail: docs/00_EXECUTIVE_SUMMARY.md. Scope: docs/02_SCOPE.md.

## Prinsip kerja agen (non-negotiable)
1. Friksi sebanding irreversibilitas.
2. Lapisan deterministik (validasi, constraint, tes) di bawah penalaran.
3. Human-in-the-loop untuk high-stakes (migrasi DB, hapus data, keamanan, rilis).
4. Jangan refactor keputusan yang disengaja diam-diam.
5. Hormati scope (docs/02). Out-of-scope → berhenti & tanya.

## Stack  (sumber: docs/09)
Flutter ≥ 3.27 · Riverpod · go_router · drift + SQLCipher (mobile) · dio + `packages/api_client` codegen · flutter_map/OSM · mobile_scanner · FCM · secure storage. Terlarang: field/path API diketik tangan; stok/terisi dihitung di klien; nilai UI di luar tokens.dart; setState lintas layar; token/foto KTP di storage biasa; paket UI tanpa docs/22.

## Struktur & konvensi  (sumber: docs/12)
Feature-first `lib/features/<modul>/{data,domain,presentation}`; semua kejadian lewat tabel drift `antrean_kejadian` + satu `SyncWorker` (`core/sync`); nilai UI hanya di `app/theme/tokens.dart`; empat state hanya lewat `core/ui/states`; lng/lat hanya lewat `core/map/geo.dart`.

## Perintah penting  (sumber: docs/11)
`flutter test` (wajib hijau + golden) · `flutter analyze` · `dart run build_runner build --delete-conflicting-outputs` ⚠️ (migrasi drift = gerbang docs/22) · `npx @stoplight/prism-cli@5 mock ../kontrak/openapi.yaml -p 4010`

## Guardrail inti  (penuh: docs/20, 21, 22)
Menu/halaman di luar Peta Rancangan v3 (docs/26) dilarang ditambah tanpa persetujuan pengguna (Mode Pembaruan) · `client_uuid` dibuat saat baris lahir dan tidak pernah diganti · angka server dan tertunda ditampilkan terpisah · jangan hapus antrean karena error jaringan/401 · aksi destruktif lewat `DialogKonfirmasi` · token di secure storage, DB lokal SQLCipher, foto KTP tidak pernah disimpan · dua makna zona: koordinasi ≠ stiker.

## Kontrak API  (sumber: docs/27_API_CONTRACT.md + openapi.yaml)
Peran paket: frontend · Kontrak: ../kontrak/openapi.yaml v0.1.3.
Presedensi: KONTRAK menang — endpoint/payload hanya dari openapi.yaml; ubah kontrak = gerbang manusia + bump versi.

## Antarmuka  (sumber: docs/26_UI_CONVENTIONS.md)
Material 3 `fromSeed #00695C`, Roboto, mobile-first 360 dp, breakpoint 600/840/1200. Jangan: nilai di luar token; spinner tanpa batas; label "Zona" tanpa koordinasi/stiker; angka digabung tanpa label.

## Alur per-task  (penuh: docs/17, 19)
Baca INDEX.md → muat dokumen relevan → konfirmasi scope → vertical slice → tes (docs/13) → DoD (docs/24).

## Definisi selesai (ringkas; penuh: docs/24)
Kriteria docs/23 · analyze + test + golden hijau · empat state · hanya token 26 · hanya api_client · kejadian lewat SyncWorker · tak melanggar docs/20/21.

## Untuk apa pun di luar ini → INDEX.md
