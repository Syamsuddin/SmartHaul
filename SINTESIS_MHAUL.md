# Sintesis blueprint mHaul ke SmartHaul

Tanggal: 2026-12-14. Sumber: paket `mHaul-blueprint.zip` (28 dokumen VCBD, `SCHEMA.sql`, `SEED.sql`, data lapangan, laporan reverse-web). Sasaran: Peta Rancangan SmartHaul v3 dan paket blueprint SmartHaul yang akan ditulis setelah peta disetujui.

## 1. Apa itu mHaul, dan mengapa ia mengubah SmartHaul

mHaul adalah blueprint penulisan ulang **Sistem Informasi Manajemen Relawan Sekumpul**, aplikasi yang sudah dijalankan Tim Induk Sekumpul (Laravel, Blade, MySQL). Blueprint-nya disusun dari pengamatan pasif halaman publik dan endpoint `/api/peta` tanpa login. Tiga fakta dari mHaul mengubah asumsi SmartHaul:

| Fakta dari mHaul | Asumsi SmartHaul sebelumnya | Akibat |
|---|---|---|
| Tim Induk **sudah punya** sistem relawan + tiga sistem satelit: `parkir.timinduksekumpul.com`, `poskes.timinduksekumpul.com`, CCTV `cctv.banjarkab.go.id` | SmartHaul membangun semuanya dari nol | SmartHaul diposisikan sebagai **penerus dan penyatu**, mewarisi data dan struktur yang ada |
| Struktur lapangan riil: **pelaksanaan → zona (10) → posko (400) → subposko (164)**, plus 74 penginapan; 638 titik berkoordinat | Struktur organisasi datar (`organisasi` → pengguna) | Hierarki Tim Induk menjadi tulang punggung; `organisasi` menyempit untuk mitra luar |
| Relawan didata lengkap: NIK, TTL, golongan darah, alamat, foto KTP, pas foto, **kartu identitas**, status keanggotaan | "Tidak memungut NIK" | Prinsip privasi direvisi: NIK disimpan terenkripsi karena kartu identitas dan verifikasi memang membutuhkannya |

## 2. Keputusan sintesis (D1–D7)

Setiap keputusan memilih satu arah dan mencatat alasannya. Yang berlabel `[KEPUTUSAN PENGGUNA]` menunggu persetujuan Anda; sisanya saya anggap default yang dapat dikoreksi.

### D1. Dua makna "zona" dipisah
- mHaul: `zona` = **zona koordinasi** (wilayah radio, nomor 1–9, "ZONA AIR", "POSKO TERLUAR"; punya frekuensi dan area jalan).
- SmartHaul v2: `zona` = **zona stiker** (biru/merah/kuning, menentukan KP dan rute).
- Keputusan: tabel `zona` SmartHaul diganti nama menjadi `zona_stiker`; tabel `zona_koordinasi` diadopsi dari mHaul apa adanya. Posko, subposko, dan penginapan mengacu ke `zona_koordinasi`; kantong parkir dan rute mengacu ke `zona_stiker`. Keduanya tidak pernah dicampur dalam satu kolom.

### D2. Hierarki Tim Induk menjadi tulang punggung; `organisasi` tetap ada untuk mitra
- Koordinator berlingkup **zona koordinasi** (seperti mHaul), bukan organisasi.
- `organisasi` dipertahankan hanya untuk pihak luar: Polres, Dishub, Dinkes, kontingen relawan kabupaten lain. Relawan luar daerah ditugaskan ke subposko dengan penanda `luar_daerah` yang sudah ada di mHaul.
- `haul` SmartHaul = `pelaksanaan` mHaul (satu tabel, nama `haul` dipertahankan). Zona koordinasi bernaung pada `haul`, sesuai mHaul (`pelaksanaan_id` teramati 2, 3, 4).

### D3. Data pribadi relawan `[KEPUTUSAN PENGGUNA]`
- Rekomendasi: **ikuti praktik Tim Induk**. Simpan NIK terenkripsi (VARBINARY/`Crypt`), foto KTP dan pas foto di penyimpanan privat yang hanya bisa dibuka admin pusat dan koordinator zona ybs, dengan log akses. Persetujuan eksplisit saat registrasi.
- Alasan: kartu identitas dan verifikasi relawan membutuhkan identitas resmi; menolaknya membuat SmartHaul tidak bisa menggantikan sistem yang ada.
- Yang tetap tidak disimpan: pelat kendaraan, rekam medis perorangan, NIK jemaah/pelapor.
- Proposal ke Tim Induk bagian "Prinsip" dan "Tata kelola data" perlu disesuaikan bila Anda setuju.

### D4. Halaman publik jemaah tidak memakai Flutter Web `[KEPUTUSAN PENGGUNA]`
- mHaul menunjukkan halaman publik Tim Induk saat ini adalah landing ringan + modal peta Leaflet, dan pola itu terbukti dipakai jemaah.
- Rekomendasi: halaman publik (info haul, peta 638 titik, rute per stiker, KP tersedia) disajikan sebagai **halaman web ringan** (Blade statis + Leaflet) yang dilayani backend dari snapshot ber-cache. Flutter tetap untuk aplikasi petugas dan dasbor koordinator/admin.
- Alasan: bundel Flutter Web berukuran beberapa MB dan berat dimuat di HP jemaah dengan sinyal buruk; halaman publik dibuka jutaan kali dan harus semurah mungkin.
- Jika Anda tetap ingin satu kode Flutter, keputusan ini dibatalkan dan risiko ukuran bundel dicatat di `16_DEBUGGING_GUIDE`.

### D5. Modul KP dan kesehatan menggantikan dua sistem satelit, dengan masa transisi
- `parkir.timinduksekumpul.com` dan `poskes.timinduksekumpul.com` adalah pemilik data saat ini. SmartHaul mengimpor data posko parkir dan posko kesehatan, lalu menjadi sumber tunggal mulai Haul ke-23. Selama transisi, SmartHaul dapat menerbitkan snapshot JSON yang dibaca kedua subdomain lama agar tidak ada dua angka.
- CCTV tetap tautan keluar (di luar cakupan, sesuai mHaul dan SmartHaul).

### D6. Stack tetap Laravel API + Flutter + PostgreSQL/PostGIS; skema mHaul dipindahkan
- Kolom `latitude`/`longitude` DECIMAL mHaul menjadi `geom` PostGIS, dengan kolom asli dipertahankan sebagai cadangan saat impor.
- `SEED.sql` (MySQL) tidak dipakai langsung; `data/*.csv` dan `relawan-sekumpul-struktur.json` menjadi sumber seeder SmartHaul.
- Jebakan dari mHaul dibawa ke `16_DEBUGGING_GUIDE` SmartHaul: koordinat dermaga zona 14 berulang (placeholder), frekuensi tertulis campur koma/titik ("146,570" vs "164.505"), penginapan tanpa `zona_id`.

### D7. Pelajaran keamanan menjadi aturan tetap SmartHaul
Dari temuan reverse-web (endpoint publik membocorkan `user`/`password` subposko; TLS tidak sah; captcha lemah):
- Semua endpoint publik lewat API Resource kolom tampilan; ada feature test anti-kebocoran yang menolak kunci `user`, `password`, `nik`, `alamat`, `hp`.
- Popup peta tidak pernah memuat data akun atau pribadi.
- TLS dengan domain resmi dan HSTS; login dengan throttle per IP dan per akun, Turnstile sebagai opsi.
- Log aktivitas (`activity_log` mHaul) digabung ke `log_audit` SmartHaul.

## 3. Fitur mHaul yang diserap

| Fitur mHaul | Masuk ke modul SmartHaul | Catatan |
|---|---|---|
| Struktur zona → posko → subposko dengan nomor, frekuensi radio, area, penanda `boleh_perempuan`, `luar_daerah`, `is_posko_terluar` | F-16 Organisasi & struktur (diperluas) | Menu baru "Struktur lapangan" |
| Pendataan relawan + verifikasi (`calon` → `aktif` → `nonaktif`/`ditolak`) | F-01 Relawan | Status keanggotaan menggantikan kolom `status` sederhana |
| Penugasan relawan ke posko/subposko dengan `peran_lapangan`, tanggal, status | F-01 Relawan | Digabung dengan shift dan check-in QR SmartHaul |
| Kartu identitas relawan (cetak PDF) | F-01 Relawan | Halaman baru; QR kartu = QR check-in |
| Rekap & laporan per zona/pelaksanaan + ekspor | F-11 Dasbor komando | Halaman baru "Rekap & laporan" |
| Master wilayah kecamatan/desa | F-16 | Dipakai relawan dan subposko |
| Peta publik 638 titik dengan cluster, filter, pencarian, arah ke Google Maps | F-10 Info publik | Ditambah lapisan KP, rute per stiker, posko kesehatan |
| Landing publik: intro, hero, 4 kartu fasilitas, tentang, kontak | F-10 Info publik | Pola halaman dipertahankan agar jemaah tidak asing |
| Login dengan captcha + persetujuan privasi | F-16 | Dipakai di dasbor web; aplikasi petugas memakai token |
| Log aktivitas | F-16 | Sudah ada sebagai `log_audit` |

Yang **tidak** diserap: Blade sebagai antarmuka dasbor (SmartHaul memakai Flutter), MySQL (SmartHaul memakai PostgreSQL), kolom akun pada subposko (diganti relasi `pengguna`), tema gelap aksen teal (token UI SmartHaul tetap Material 3; nilai hex mHaul pun masih `[TERBUKA]`).

## 4. Dampak ke Peta Rancangan (v2 → v3)

| | v2 | v3 | Perubahan |
|---|---|---|---|
| Menu (semua peran) | 30 | 32 | Admin: + Struktur lapangan, + Rekap & laporan |
| Submenu | 35 | 41 | Zona koordinasi, Posko & subposko, Kartu identitas, Master wilayah, dua kartu publik (Peta, Tautan fasilitas) |
| Halaman | 35 | 40 | + Zona koordinasi, Posko & subposko (peta editor), Kartu identitas, Rekap & laporan, Master wilayah |
| Rute API | 83 | 97 | + zona-koordinasi, posko, subposko (CRUD), relawan/{id}/kartu, relawan/{id}/verifikasi, laporan/rekap, wilayah |
| Tabel | 29 | 34 | zona → zona_stiker; + zona_koordinasi, posko, subposko, ref_kecamatan, ref_desa_kelurahan; relawan, penugasan, posko, penginapan diperluas |
| Peran | 5 | 5 | Koordinator berlingkup zona koordinasi |

Seluruh baris baru berasal dari F-01, F-10, F-11, atau F-16. Tidak ada baris tanpa asal.

## 5. Data lapangan yang dibawa (disalin ke `smarthaul/data/`)

| Berkas | Isi | Pemakaian di SmartHaul |
|---|---|---|
| `zona.csv` | 10 zona koordinasi | seeder `zona_koordinasi` |
| `posko.csv` | 400 posko berkoordinat | seeder `posko` |
| `subposko.csv` | 164 subposko | seeder `subposko` |
| `penginapan.csv` | 74 penginapan | seeder `penginapan` |
| `relawan-sekumpul-struktur.json` | hierarki pelaksanaan → zona → posko → subposko | verifikasi relasi saat impor |
| `relawan-sekumpul.geojson` | 638 fitur GeoJSON kolom tampilan | uji peta publik dan uji anti-kebocoran |

Data diambil dari endpoint publik Tim Induk pada 2026-12-14 tanpa kolom akun. Pemakaiannya sebagai seed produksi tetap memerlukan izin Tim Induk; untuk pengembangan dan demo, data ini cukup.

## 6. Pertanyaan terbuka yang diwarisi dari mHaul

- Nama ketiga pelaksanaan (id 2, 3, 4) dan apakah masing-masing adalah satu tahun haul.
- Format kartu identitas resmi dan isi rekap yang dipakai Tim Induk sekarang.
- Apakah dasbor sistem lama memiliki alur yang tidak teramati (semua rancangan dasbor mHaul berlabel `[ASUMSI]`).
- Apakah `poskes.timinduksekumpul.com` sudah mencatat kunjungan pasien, agar modul kesehatan SmartHaul tidak menduplikasi.
