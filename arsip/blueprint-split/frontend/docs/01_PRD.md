# 01 — PRD

Pemilik fitur & user story sisi frontend. Kriteria terima: docs/23. Halaman → pola: docs/26. Endpoint: `../kontrak/openapi.yaml`.

## Fitur (semua MVP; urutan pengerjaan docs/03)
| ID | Fitur | Halaman (docs/26) | Offline |
|---|---|---|---|
| F-16 | Masuk; Struktur lapangan (Zona koordinasi, Posko & subposko peta editor); Organisasi mitra; Pengguna; Master wilayah; Periode haul & data historis | 7 | cache baca |
| F-17 | Antrean kejadian, SyncWorker, Status sinkronisasi | 1 | inti |
| F-01 | Daftar relawan & verifikasi; Shift & penugasan; Kartu identitas; Check-in QR; Tugas saya | 5 | ya |
| F-03 | Kantong parkir; Pencatat gerbang KP (grid Bus/R4/R2 × stiker); Rekap kendaraan | 3 | pencatat ya |
| F-05 | Jaringan J & P (peta); Rute resmi; Susun rute; Zona & stiker | 4 | cache baca |
| F-06 | Daftar laporan; Detail laporan; Buat laporan | 3 | ya |
| F-02 | Stok barang; Mutasi logistik | 2 | mutasi ya |
| F-04 | Dapur umum; Produksi & penyaluran | 2 | produksi ya |
| F-07 | Posko kesehatan; Catat kunjungan | 2 | kunjungan ya |
| F-08 | Penginapan | 1 | cache |
| F-09 | Fasilitas kebersihan (+ ubah kondisi) | 1 | ya |
| F-11 | Dasbor komando; Peta operasi; Rekap & laporan | 3 | cache |
| F-12 | Kotak masuk WA (verifikasi draf) | 1 | online |
| F-13 | Ringkasan AI | 1 | online |
| F-14 | Prediksi kebutuhan | 1 | online |
| F-18 | Pengumuman (daftar, draf, terbitkan dengan konfirmasi) + notifikasi push | 1 | cache |

## User story inti
- Sebagai **petugas gerbang KP**, saya ingin satu layar dengan tombol besar Bus/R4/R2 per warna stiker yang langsung mencatat tanpa menunggu jaringan, agar saya tidak kehilangan hitungan saat arus deras.
- Sebagai **relawan**, saya ingin membuka aplikasi dan langsung melihat tugas saya dan tombol check-in, tanpa menu lain.
- Sebagai **koordinator zona**, saya ingin memverifikasi relawan dari HP, melihat laporan zona saya, dan menerbitkan pengumuman internal.
- Sebagai **admin**, saya ingin dasbor dan peta operasi di laptop, memuat rute resmi, dan menerbitkan pengumuman publik dengan konfirmasi.
- Sebagai **petugas apa pun**, saya ingin tahu berapa catatan saya yang belum terkirim dan mengapa ada yang ditolak.

## Non-fungsional
Layar kerja ≤ 3 detik dari dingin; semua target sentuh ≥ 48 dp; terbaca di bawah matahari (kontras AA, skema terang default di lapangan); APK ≤ 40 MB; bekerja di Android 8 / RAM 3 GB; tanpa crash saat field sensitif tidak ada di JSON.
