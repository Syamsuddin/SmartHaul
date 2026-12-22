# 23 — Arsip kriteria P1 (diterima 2026-12-22, PR #18)

Dipindahkan dari `docs/23_ACCEPTANCE_CRITERIA.md` setelah slice P1 lulus gerbang;
penegaknya kini test suite (`StrukturTest`, `PenggunaTest`, `HaulTest`,
`DataHistorisTest`, `BuatAdminTest`, `LingkupTest`, `SyncTest`, `PetaTest`, `KontrakTest`).

## P1 — F-16 Struktur & akun (backend)
- Given admin, When membuat akun koordinator zona 1 lewat `POST /pengguna`, Then akun itu bisa login; `PATCH aktif=false` → token yang sedang dipakai langsung ditolak 401.
- Given koordinator zona 1, When `GET /posko?zona_koordinasi_id=<zona 6>`, Then daftar kosong; `PATCH /posko/{posko zona 6}` → 403 `di_luar_lingkup`.
- Given haul 23 aktif, When haul lain diaktifkan, Then 409; tetap satu yang aktif.
- Given `PATCH /haul/{id}` fase `kepulangan`, Then mutasi parkir berikutnya bercap `kepulangan`, dan perubahan tercatat di `log_audit`.
- Given server baru tanpa akun, Then ada satu cara terdokumentasi membuat admin pertama tanpa menaruh kata sandi di repo atau riwayat perintah.
- **Verifikasi:** `php artisan test --filter="Struktur|Pengguna|Haul|Lingkup"`; `validate_terpadu.py` melaporkan 97/97 rute.

## P1 — F-17, F-11 Penutupan selisih (backend)
- Given satu kejadian untuk **setiap** nilai enum `jenis` di kontrak, When `POST /sync/push`, Then semuanya `diterima`; kirim ulang → semuanya `duplikat`.
- Given peran yang ditolak endpoint langsung, When kejadian yang sama dikirim lewat sync, Then `ditolak` dengan `code` yang sama.
- Given `GET /peta`, Then lapisan dapur dan laporan aktif ada dan mematuhi lingkup.
- **Verifikasi:** `php artisan test --filter="Sync|Peta|Kontrak"`.

## Catatan penerimaan
- G-02 dipenuhi perintah `smarthaul:buat-admin` (docs/10 § Admin pertama di produksi).
- G-03 diganti penuh menjadi `kunjungan` (tanpa alias, keputusan Pak Syams 2026-12-22).
- Koordinator hanya dapat membuat/mengelola akun petugas & relawan dalam lingkupnya (keputusan Pak Syams 2026-12-22).
- Suite penuh hijau di CI (PHP 8.3 + PostGIS); PostgreSQL/PostGIS tidak tersedia di mesin lokal.