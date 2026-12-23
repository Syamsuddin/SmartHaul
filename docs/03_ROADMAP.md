# 03 — ROADMAP

Satu rilis untuk Haul ke-23. Tiap fase = satu irisan vertikal yang bisa didemokan. Fitur: docs/01. Kriteria: docs/23.

## Selesai — backend (2026-12-14)
| Fase | Hasil | Letak kode |
|---|---|---|
| B1 Fondasi | login, lingkup, seeder Tim Induk, `/sync/pull`, `/peta` | `main` |
| B2 Kejadian offline | `/sync/push`, kantong parkir, snapshot publik | `main` |
| B3 Laporan & relawan | siklus laporan, kartu, check-in, retensi data anak | `main` |
| B4 Lalu lintas | zona stiker, persimpangan, jalur, rute bersambung | `main` |
| B5a Layanan | logistik, dapur, kesehatan, penginapan, kebersihan | `main` |
| B5b Komando | dasbor, rekap xlsx, pengumuman | `main` |
| B6 Landing | laman `/` dan `/peta` | `main` |
| B7 AI | webhook WA, draf, ringkasan, prediksi, chat | `main` |
| Remediasi B1 | captcha, pencabutan token nonaktif, pagar seeder | `main` |

Empat cabang terakhir bertumpuk dan digabung ke `main` berurutan 2026-12-22: B5b → B6 → B7 → remediasi (PR #10–#13).

## Kesenjangan kode ↔ blueprint (diperiksa pada cabang `claude/remediasi-review-b1`, 2026-12-22)
| Kode | Temuan | Bukti | Ditutup di |
|---|---|---|---|
| G-01 | **22 dari 97 operasi belum berkode**: `/haul`, `/data-historis`, `/zona-koordinasi`, `/posko`, `/subposko`, `/organisasi`, `/pengguna` (GET/POST/PATCH) dan `GET /wilayah`. Tanpa `PATCH /haul/{id}` fase aktif tidak bisa ditetapkan lewat API, sehingga mutasi parkir ditolak | `backend/routes/api.php` vs `kontrak/openapi.yaml` | P1 — ditutup PR #18 (2026-12-22) |
| G-02 | Produksi tidak punya jalan membuat admin pertama: hanya `DemoSeeder` yang membuat akun, dan ia menolak di luar `local`/`testing` | `database/seeders/` | P1 — ditutup PR #18 (2026-12-22) |
| G-03 | Kontrak menamai jenis sync `kunjungan`; backend hanya mengenal `kunjungan_kesehatan`. Klien yang patuh kontrak akan ditolak | `app/Actions/Sync/TerimaKejadian.php` | P1 — ditutup PR #18 (2026-12-22) |
| G-04 | Jenis sync `kondisi_fasilitas` ada di kontrak tetapi ditolak backend, padahal F-09 dirancang offline | idem | P1 — ditutup PR #18 (2026-12-22) |
| G-05 | Galat per item sync: kontrak sudah diselaraskan (v0.1.4); uji kontrak untuk item `ditolak` belum ada di backend | docs/27 | P0 — ditutup PR #15 (2026-12-22) |
| G-06 | `GET /peta` belum memuat lapisan dapur dan laporan aktif yang disebut kontrak | `app/Actions/Peta/SusunLapisan.php` | P1 — ditutup PR #18 (2026-12-22) |
| G-07 | Halaman publik Tanya SmartHaul (F-15) belum ada; baru endpoint-nya | `routes/web.php` | P8 |
| G-08 | Pengiriman FCM memakai token statis dari `.env`; FCM HTTP v1 butuh token OAuth berumur pendek | `app/Services/Push/KirimPushFcm.php` | P8 |
| G-09 | Horizon, log JSON, `X-Request-Id`, `deploy/deploy.sh`, dan pembersihan `sync_penolakan`/`pesan_wa` belum ada | `composer.json`, `routes/console.php` | P8 |
| G-10 | Uji beban k6 tertulis tetapi belum pernah dijalankan | `tests/k6/snapshot.js` | P8 |
| G-11 | Kontrak mengaku OpenAPI 3.0.3 tetapi memakai 9 ungkapan khas 3.1 (`type: "null"` × 8, `exclusiveMinimum` berupa angka); Redocly lint gagal, dan codegen Dart berisiko menghasilkan model yang salah | `kontrak/openapi.yaml`, lint 2026-12-22 | P0 — ditutup PR #14 (2026-12-22): dokumen pindah penuh ke 3.1.0 |

## Fase berikutnya (terpadu)
| Fase | Sisi | Tujuan demoable | Fitur | Syarat |
|---|---|---|---|---|
| P0 — Keputusan & penggabungan (SELESAI 2026-12-22) | kontrak + backend | Empat cabang masuk `main`; kontrak v0.1.4 terpasang, lint kontrak hijau, dengan uji kontrak untuk item `ditolak` | F-17 | persetujuan penggabungan dari Pak Syams (diberikan) |
| P1 — Struktur, akun & sync lengkap (SELESAI 2026-12-22) | backend | Admin membuat akun, mengatur zona/posko, dan menetapkan fase aktif lewat API; 97/97 operasi berkode; 8/8 jenis kejadian diterima | F-16, F-14 (data historis), F-17, F-11 | P0 |
| P2 — Fondasi aplikasi (SELESAI 2026-12-22) | frontend | Login, menu per peran, basis data lokal terenkripsi, klien hasil codegen, tema token, empat state | F-16 (masuk), F-17 | P0; boleh memakai Prism |
| P3 — Pencatat KP offline (SELESAI 2026-12-23) | frontend + uji BE | 25 ketukan dalam mode pesawat → online → 25 diterima; kirim ulang → 25 duplikat | F-03, F-17 | P1, P2 |
| P4 — Relawan & laporan | frontend | Tugas saya, check-in QR, buat laporan offline, verifikasi, kartu | F-01, F-06 | P3 |
| P5 — Kejadian lain | frontend | Dapur, logistik, kunjungan, kebersihan, kondisi jalur lewat antrean yang sama | F-02, F-04, F-05, F-07, F-09 | P3 |
| P6 — Dasbor & peta | frontend | Dasbor, peta operasi, struktur lapangan, jaringan J & P, susun rute, rekap | F-05, F-11, F-16 | P1, P2 |
| P7 — Komunikasi & AI | frontend | Pengumuman + push, kotak masuk WA, ringkasan, prediksi, penginapan, pengaturan | F-08, F-12, F-13, F-14, F-16, F-18 | P6 |
| P8 — Siap produksi | backend + operasi | G-07 s/d G-10 tertutup; latihan deploy dan rollback di staging | F-10, F-15 | P1; boleh sejajar P4–P7 |
| P9 — Uji lapangan | semua | Uji coba di kegiatan kecil (September 2027), perbaikan, kontrak dibekukan di 1.0.0 | semua | P3–P8 |

P1 dan P2 boleh berjalan sejajar karena Prism mewakili backend dari kontrak yang sama.
