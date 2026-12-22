# 09 — STACK

Versi backend dibaca dari `backend/composer.lock`. Versi frontend adalah **target**: belum ada `pubspec.yaml`; versi stabil diperiksa di pub.dev pada 2026-12-22. Kunci dengan lock file saat P2 dimulai.

## Backend
| Lapisan | Teknologi | Versi |
|---|---|---|
| Bahasa / framework | PHP, Laravel (API) | 8.3, 13.46 |
| Auth | Sanctum (token per perangkat) | 4.5 |
| Basis data | PostgreSQL + PostGIS; `clickbar/laravel-magellan` | 16, 3.4; 1.9 |
| Cache / antrean | Redis, `queue:work` di bawah supervisor | 7 |
| PDF kartu | `laravel-dompdf` + `simple-qrcode` | 3.1, 4.2 |
| Ekspor | `maatwebsite/excel` | 3.1 |
| AI / WA / push / captcha | klien HTTP Laravel, tanpa SDK | — |
| Laman publik | Blade + Leaflet (aset lokal) | — |
| Mutu | PHPUnit, Spectator, larastan level 6, Pint; k6 | 11.5, 2.3, 3.16, 1.32 |

Laravel 13 dipilih pengguna 2026-12-14 (Laravel 11 tidak lagi ditambal dan tidak cocok dengan Spectator 2). Horizon direncanakan di P8, belum terpasang; memasangnya lewat docs/22.

## Frontend
| Lapisan | Teknologi | Versi target |
|---|---|---|
| Framework | Flutter / Dart | 3.47.5 / 3.13.4 (terkunci P2, disetujui pemilik 2026-12-22; target awal 3.50 / 3.14) |
| State | flutter_riverpod + riverpod_generator | ^3.5, ^4.0 |
| Navigasi | go_router | ^18.2 |
| DB lokal | drift + drift_flutter + sqlite3 (sumber `sqlite3mc`, terenkripsi) | ^2.36, ^0.3, ^3.9 |
| HTTP & klien | dio + `packages/api_client` (codegen dart-dio, json_serializable) | ^5.11 |
| Peta | flutter_map + flutter_map_marker_cluster; cache tile bawaan flutter_map | ^8.4 |
| QR | mobile_scanner | ^7.5 |
| Push | firebase_core, firebase_messaging | ^5.3, ^17.2 |
| Penyimpanan aman | flutter_secure_storage | ^11.2 |
| Konektivitas & latar | connectivity_plus, workmanager (Android), background_fetch (iOS) [ASUMSI] | ^7.3, ^0.10, ^2.0 |
| Gambar & berbagi | image, image_picker, printing, share_plus | ^4.13, ^1.2, ^6.0, ^13.3 |
| Mutu | very_good_analysis, mocktail, alchemist (golden), build_runner | ^11.0 (11.1 menuntut Dart 3.14), ^1.0, ^0.15, ^2.17 |

### Perubahan dari blueprint lama
| Lama | Sekarang | Alasan |
|---|---|---|
| `sqlcipher_flutter_libs` | `sqlite3` v3 dengan `hooks.user_defines.sqlite3.source: sqlite3mc` | Paket lama berhenti dan tidak lagi berbuat apa-apa; memakainya bisa menghasilkan basis data **tanpa enkripsi** |
| `golden_toolkit` | `alchemist` | Dihentikan |
| `flutter_map_tile_caching` | cache bawaan flutter_map 8 | Berlisensi GPL-3, sedangkan repo MIT |
| Flutter ≥ 3.27, Riverpod 2, go_router 14 | tabel di atas | Dua tahun tertinggal; belum ada kode yang perlu dimigrasi |

## Kontrak
OpenAPI 3.1.0 (sejak PR #14); Redocly CLI 1 (lint), Prism 5 (mock), openapi-generator (codegen Dart), Spectator (uji respons).

## Teknologi terlarang (+ alasan)
- **MySQL**: skema memakai PostGIS.
- **Blade untuk dasbor/CRUD; Flutter untuk laman publik**: docs/08.
- **Kolom absolut yang ditimpa untuk stok/terisi/porsi**, atau menghitungnya di klien sebagai kebenaran.
- **Path, field, atau model API tulisan tangan di Dart**: hanya hasil codegen.
- **SDK/kunci Claude, WhatsApp, FCM admin di klien**; kunci di luar `.env`.
- **GetX, Provider tambahan, `setState` lintas layar**: satu pola state.
- **Paket komponen UI siap pakai** tanpa docs/22; **SharedPreferences untuk token**.
- **Paket berlisensi GPL/AGPL** di aplikasi: bertabrakan dengan lisensi repo.
- **Endpoint DELETE data induk; `forceDelete` laporan**.
