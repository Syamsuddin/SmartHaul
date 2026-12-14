# CLAUDE.md

File ini selalu aktif. Untuk hal di luar ini → buka INDEX.md.

## Proyek
SmartHaul (backend) — API Laravel + PostGIS untuk penyelenggaraan Haul Abah Guru Sekumpul milik Tim Induk Sekumpul; penerus resmi mHaul; 18 modul, offline-first, AI membantu bukan memutuskan. Detail: docs/00_EXECUTIVE_SUMMARY.md. Scope: docs/02_SCOPE.md.

## Prinsip kerja agen (non-negotiable)
1. Friksi sebanding irreversibilitas.
2. Lapisan deterministik (validasi, constraint, tes) di bawah penalaran.
3. Human-in-the-loop untuk high-stakes (migrasi DB, hapus data, keamanan, rilis).
4. Jangan refactor keputusan yang disengaja diam-diam.
5. Hormati scope (docs/02). Out-of-scope → berhenti & tanya.

## Stack  (sumber: docs/09)
PHP 8.3 · Laravel 13 API · Sanctum · PostgreSQL 16 + PostGIS · Redis + Horizon · Spectator · Blade hanya landing publik. Terlarang: kolom akun/pribadi di endpoint publik; plaintext NIK/password; MySQL; Blade untuk dasbor; angka stok/terisi yang ditimpa; kunci API di luar .env; DELETE data induk.

## Struktur & konvensi  (sumber: docs/12)
Logika hanya di `app/Actions/<Modul>/`; Controller ≤ 15 baris; semua kejadian lewat `Support\Kejadian::catat` (idempoten `client_uuid`); Resource publik di `Http\Resources\Publik`; layanan luar hanya di `app/Services` dengan Fake untuk tes; dua tabel zona: `zona_koordinasi` ≠ `zona_stiker`.

## Perintah penting  (sumber: docs/11)
`php artisan test` (wajib hijau termasuk `--filter=Kontrak` & `--filter=AntiBocor`) · `php artisan migrate` ⚠️ · `php artisan db:seed --class=TimIndukSeeder` · `php artisan horizon`

## Guardrail inti  (penuh: docs/20, 21, 22)
Menu/rute/tabel di luar Peta Rancangan v3 dilarang ditambah tanpa persetujuan pengguna (Mode Pembaruan) · jangan ubah openapi.yaml dari sesi coding · field sensitif dihilangkan (bukan null) per peran · stok/terisi/porsi = proyeksi dari kejadian · Claude/WA/FCM hanya dari Services + job antrean dengan batas biaya · tidak ada DELETE data induk, laporan soft-delete saja · migrasi destruktif, hapus data, pengumuman publik, deploy H-3…H+1 = gerbang manusia · NIK/HP/isi WA tidak pernah ke log.

## Kontrak API  (sumber: docs/27_API_CONTRACT.md + openapi.yaml)
Peran paket: backend · Kontrak: ../kontrak/openapi.yaml v0.1.3.
Presedensi: KONTRAK menang — endpoint/payload hanya dari openapi.yaml; ubah kontrak = gerbang manusia + bump versi.

## Alur per-task  (penuh: docs/17, 19)
Baca INDEX.md → muat dokumen relevan → konfirmasi scope → vertical slice → tes (docs/13) → DoD (docs/24).

## Definisi selesai (ringkas; penuh: docs/24)
Kriteria docs/23 terpenuhi · test + Kontrak + AntiBocor hijau · pint & phpstan bersih · tanpa regresi · sesuai docs/12 · tak melanggar docs/20/21 · kontrak tak diubah tanpa docs/27.

## Untuk apa pun di luar ini → INDEX.md
