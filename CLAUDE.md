# CLAUDE.md

File ini selalu aktif. Untuk hal di luar ini → buka INDEX.md.

## Proyek
SmartHaul — sistem penyelenggaraan Haul Abah Guru Sekumpul milik Tim Induk Sekumpul: backend Laravel + PostGIS, aplikasi Flutter offline-first, laman publik Blade, satu kontrak API. AI membantu, bukan memutuskan. Detail: docs/00_EXECUTIVE_SUMMARY.md. Scope: docs/02_SCOPE.md. Fase berikutnya: docs/03_ROADMAP.md.

## Prinsip kerja agen (non-negotiable)
1. Friksi sebanding irreversibilitas.
2. Lapisan deterministik (validasi, constraint, tes) di bawah penalaran.
3. Human-in-the-loop untuk high-stakes (migrasi DB, hapus data, keamanan, rilis).
4. Jangan refactor keputusan yang disengaja diam-diam.
5. Hormati scope (docs/02). Out-of-scope → berhenti & tanya.

## Stack  (sumber: docs/09)
**Backend** PHP 8.3 · Laravel 13 · Sanctum · PostgreSQL 16 + PostGIS · Redis. **Frontend** Flutter 3.50 · Riverpod 3 · go_router · drift terenkripsi · dio + klien codegen. Terlarang: MySQL; Blade untuk dasbor; model API tulisan tangan; kunci layanan di klien; paket GPL.

## Struktur & konvensi  (sumber: docs/12)
Backend: logika hanya di `app/Actions/<Modul>`, kejadian lewat `Support\Kejadian::catat`, layanan luar hanya di `app/Services` dengan versi palsu. Frontend: `lib/features/<modul>/{data,domain,presentation}`, kejadian lewat `antrean_kejadian` + satu `SyncWorker`, nilai rupa hanya di `tokens.dart`. Domain berbahasa Indonesia.

## Perintah penting  (sumber: docs/11)
`backend/`: `php artisan test` · `php artisan migrate` ⚠️ — `frontend/`: `flutter test` · `flutter analyze` — akar: `bash scripts/validate.sh` · `python3 scripts/validate_terpadu.py`

## Kontrak API  (sumber: docs/27, kontrak/KONTRAK.md)
`kontrak/openapi.yaml` v0.1.4, 97 operasi. KONTRAK menang atas kedua sisi. Mengubahnya = gerbang manusia + naik versi, di PR tersendiri sebelum kode.

## Guardrail inti  (penuh: docs/20, 21, 22)
- Menu, halaman, rute, dan tabel di luar Peta Rancangan dilarang ditambah tanpa persetujuan pengguna (Mode Pembaruan).
- Stok, terisi, porsi = proyeksi server dari kejadian; klien menampilkan angka server dan tertunda terpisah.
- `client_uuid` lahir bersama baris dan tidak pernah diganti; antrean tidak dihapus karena error.
- Field sensitif dihilangkan, bukan `null`; NIK, HP, isi WA, data anak tidak pernah ke log.
- `zona_koordinasi` ≠ `zona_stiker`; GeoJSON `[lng, lat]`.
- Migrasi destruktif, hapus data, pengumuman publik, deploy H-3…H+1, dan penggabungan ke `main` = gerbang manusia.

## Alur per-task  (penuh: docs/17, 19)
Baca INDEX.md → pilih sisi → muat dokumen relevan → konfirmasi scope → vertical slice → tes (docs/13) → DoD (docs/24).

## Definisi selesai (ringkas; penuh: docs/24)
Kriteria docs/23 terpenuhi · tes sisi terkait hijau (backend: + `Kontrak`, `AntiBocor`; frontend: + analyze, golden) · tanpa regresi · kedua validator hijau · alur terbukti dari layar ke backend nyata.
