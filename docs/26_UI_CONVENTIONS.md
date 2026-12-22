# 26 — UI_CONVENTIONS

Rumah tunggal fakta antarmuka, untuk aplikasi Flutter dan laman publik. Verifikasi: docs/23. Nilai di luar tabel token TERLARANG (rumah kode: `frontend/lib/app/theme/tokens.dart`).

## Jangkar desain
Material 3 standar dari `ColorScheme.fromSeed(seedColor: #00695C)` dengan Roboto; mobile-first untuk petugas/relawan, adaptif untuk dasbor. Logo sudah ada (huruf ح, hijau `#0B6B3A`), tetapi warna aplikasi belum diselaraskan; keputusannya T-08 di docs/02.

## Tabel token
| Kategori | Nama | Nilai |
|---|---|---|
| Warna | seed | `#00695C` |
| Warna | primary (terang/gelap, hasil fromSeed) | `#006A60` / `#53DBC9` |
| Warna | surface (terang/gelap) | `#F4FBF8` / `#0E1513` |
| Warna | error | `#BA1A1A` |
| Warna semantik | kondisi `lancar`/`baik`/`tersedia` | `#2E7D32` |
| Warna semantik | `padat`/`perlu_perhatian`/`hampir_penuh` | `#F9A825` |
| Warna semantik | `macet`/`rusak`/`penuh`/`darurat` | `#C62828` |
| Warna semantik | `ditutup`/nonaktif | `#616161` |
| Warna stiker | biru / merah / kuning / tanpa stiker | `#1565C0` / `#C62828` / `#F9A825` / `#9E9E9E` |
| Tipografi | keluarga | Roboto (bawaan M3) |
| Tipografi | skala | M3 default: displaySmall 36, headlineSmall 24, titleLarge 22, titleMedium 16, bodyLarge 16, bodyMedium 14, labelLarge 14 |
| Tipografi | angka pencatat | displaySmall 36, tabular figures |
| Spasi | satuan | 4 dp; padding halaman 16; jarak kartu 12 |
| Radius | kartu / tombol / chip | 12 / 20 (M3 full) / 8 |
| Elevasi | kartu / dialog | level 1 / level 3 (M3) |
| Target sentuh | minimum | 48 × 48 dp; tombol grid pencatat 72 × 64 dp |
| Ikon | set | Material Symbols (bawaan); tidak campur set lain |

## Target perangkat & breakpoint
Mobile-first; wajib layak di **360 dp**. Breakpoint M3: < 600 compact (bottom bar / drawer), 600–839 medium (navigation rail), ≥ 840 expanded (sidebar permanen; dasbor dua kolom), ≥ 1200 tiga kolom untuk Dasbor komando & Peta operasi. Dasbor web diuji di 1280 × 800.

## Inventaris komponen (rumah: `frontend/lib/core/ui/widgets`, `frontend/lib/core/ui/states`)
| Komponen | Varian | Catatan |
|---|---|---|
| `GridPencatat` | jenis × stiker; langkah +1/+5; Undo 5 detik | tombol 72×64, angka server + tertunda terpisah |
| `KartuAngka` | nilai, label, delta tertunda, waktu diperbarui | dasbor & layar kerja |
| `BadgeStatus` | status laporan / keanggotaan / sinkron / kondisi | warna dari token semantik |
| `DialogKonfirmasi` | judul, objek, konsekuensi, tombol destruktif merah | wajib untuk terbitkan, nonaktifkan, batalkan, logout dengan antrean |
| `FieldFormulir` | teks, angka, pilih, tanggal/jam, lokasi (GPS/posko), foto | label selalu tampak, pesan validasi di bawah field |
| `DaftarBerfilter` | pencarian + chip filter + paginasi tak hingga | semua halaman pola daftar |
| `PetaDasar` | tile OSM cache, lapisan toggle, marker cluster | satu helper lng/lat |
| `EmptyState` / `LoadingState` / `ErrorState` | ikon + judul + aksi | satu-satunya cara menampilkan tiga state itu |
| `BannerSinkron` | n belum terkirim · n ditolak · kirim sekarang | di atas layar kerja petugas |
| `PemindaiQr` | kamera + senter | check-in |

## Peta halaman → pola (40: 38 Flutter + 2 publik)
| Halaman | Pola | Navigasi | Offline |
|---|---|---|---|
| Masuk | autentikasi | — | — |
| Dasbor komando (tampil sebagai "Dasbor zona/organisasi" bagi koordinator) | dasbor | sidebar/drawer | cache |
| Peta operasi | peta | Dasbor komando | cache |
| Zona koordinasi · Organisasi mitra · Pengguna · Master wilayah · Periode haul & data historis | daftar (+ lembar formulir) | Struktur lapangan / Pengaturan | cache |
| Posko & subposko | daftar + peta editor | Struktur lapangan | cache |
| Daftar relawan & verifikasi | daftar | Relawan | ya |
| Shift & penugasan | daftar | Relawan | ya |
| Kartu identitas | detail (PDF) | Daftar relawan | tidak |
| Check-in QR | formulir (pemindai) | bottom bar relawan | ya |
| Tugas saya | daftar | bottom bar relawan | ya |
| Stok barang · Dapur umum · Kantong parkir · Posko kesehatan · Penginapan · Fasilitas kebersihan · Pengumuman | daftar | menu modul | cache/ya |
| Mutasi logistik · Produksi & penyaluran · Catat kunjungan | formulir | menu modul | ya |
| Pencatat gerbang KP | formulir (grid) | Parkir | ya (mobile saja) |
| Rekap kendaraan · Rekap & laporan · Prediksi kebutuhan | dasbor | Lalu lintas / Rekap / Analitik AI | tidak |
| Jaringan J & P · Rute resmi · Zona & stiker | daftar + peta | Lalu lintas | cache |
| Susun rute | formulir (urutan + peta) | Rute resmi | tidak |
| Daftar laporan · Kotak masuk WA | daftar | Laporan | ya / tidak |
| Detail laporan | detail | Daftar laporan | ya |
| Buat laporan | formulir | bottom bar | ya |
| Ringkasan AI | detail | Analitik AI | tidak |
| Status sinkronisasi | detail | bottom bar petugas/relawan | ya |
| Info haul (publik, Blade: `/` dan `/peta`) | dasbor | publik | snapshot |
| Tanya SmartHaul (publik, Blade) | formulir | publik | tidak |

Aksi destruktif (terbitkan publik, nonaktifkan, batalkan penugasan, logout dengan antrean) WAJIB `DialogKonfirmasi` (selaras docs/22).

## Empat state wajib
Setiap halaman Flutter ber-data merender `LoadingState` (≤ 10 detik lalu `ErrorState` "butuh sinyal" untuk online-only), `EmptyState` dengan aksi (mis. "Belum ada laporan — Buat laporan"), `ErrorState` dengan pesan kontrak + Coba lagi, dan state sukses. Halaman offline menampilkan data cache dengan `BannerSinkron`, bukan `LoadingState`.

## Laman publik (Blade)
CSS ditulis tangan, tanpa kerangka siap pakai; Leaflet dari aset lokal; total aset per laman ≤ 200 KB dan diukur tes (`LandingTest`). Laman peta sudah 162,6 KB, jadi pustaka tambahan hampir pasti melanggar anggaran. Halaman Tanya SmartHaul menampilkan FAQ statis bila chat menjawab 503.

## Bahasa & nada mikroteks
Bahasa Indonesia, nada netral-dinas singkat; kata kerja tombol konsisten: Simpan, Kirim sekarang, Verifikasi, Terbitkan, Nonaktifkan, Batalkan, Coba lagi; tanggal `12 Des 2027, 18.15 WITA`; angka ribuan dengan titik (`1.240`); istilah tetap: "KP" setelah disebut penuh sekali, "zona koordinasi" vs "zona stiker" tidak pernah disingkat "zona" saja.

## Aksesibilitas dasar
Kontras teks minimal WCAG AA 4,5:1. Kuning `#F9A825` (1,9:1) dan abu `#9E9E9E` (2,6:1) **gagal** sebagai teks di atas surface terang: pakai hanya sebagai latar atau ikon, dengan teks gelap (`onSurface` skema terang, ≥ 6:1). Teks di atas merah, hijau, dan biru memakai putih. Status dan warna stiker selalu disertai kata, bukan warna saja; setiap input berlabel; fokus keyboard terlihat di web; `Semantics` pada tombol grid ("Tambah 5 motor stiker merah"); ukuran teks sistem dihormati hingga 1.3×. Lanjutan `[TERBUKA]` pasca-MVP.

## Larangan UI
- Nilai di luar tabel token; kata sifat estetika tanpa token.
- Paket UI komponen baru tanpa docs/22; ikon dari set berbeda; emoji dalam antarmuka.
- Gradien/glassmorphism/animasi dekoratif; spinner tanpa batas waktu.
- Teks placeholder tersisa; data sensitif di widget yang bisa tampil ke peran lain; angka server dan tertunda digabung tanpa label.
- Dropdown atau label "Zona" tanpa kata koordinasi/stiker.
