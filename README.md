<div align="center">

<img src="assets/branding/banner.svg" alt="SmartHaul — Platform digital manajemen haul Abah Guru Sekumpul" width="100%">

<br><br>

<img src="https://img.shields.io/badge/status-B1%20fondasi%20selesai-F4B400?style=for-the-badge" alt="Status: B1 fondasi selesai">
<img src="https://img.shields.io/badge/untuk-Tim%20Induk%20Sekumpul-0B6B3A?style=for-the-badge" alt="Untuk Tim Induk Sekumpul">
<img src="https://img.shields.io/badge/offline-first-C62828?style=for-the-badge" alt="Offline-first">
<img src="https://img.shields.io/badge/jemaah-5%2C3%20juta-C62828?style=for-the-badge" alt="5,3 juta jemaah">
<img src="https://img.shields.io/badge/lisensi-MIT-0B6B3A?style=for-the-badge" alt="Lisensi MIT">

<br>

<img src="https://img.shields.io/badge/PHP-8.3%2B-777BB4?style=flat-square&logo=php&logoColor=white" alt="PHP 8.3+">
<img src="https://img.shields.io/badge/Laravel-13-FF2D20?style=flat-square&logo=laravel&logoColor=white" alt="Laravel 13">
<img src="https://img.shields.io/badge/PostgreSQL%2016-4169E1?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL 16">
<img src="https://img.shields.io/badge/PostGIS-2F6F8F?style=flat-square&logo=postgresql&logoColor=white" alt="PostGIS">
<img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter">
<img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white" alt="Dart">
<img src="https://img.shields.io/badge/Riverpod-00B4AB?style=flat-square" alt="Riverpod">
<img src="https://img.shields.io/badge/drift%20(SQLite)-003B57?style=flat-square&logo=sqlite&logoColor=white" alt="drift">
<img src="https://img.shields.io/badge/kontrak%20API-v0.1.2%20%C2%B7%2097%20operasi-6BA539?style=flat-square&logo=openapiinitiative&logoColor=white" alt="Kontrak API v0.1.2, 97 operasi">
<img src="https://img.shields.io/badge/Android%20%C2%B7%20iOS%20%C2%B7%20Web-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android, iOS, Web">

<h3>Satu aplikasi untuk menata 5,3 juta jemaah, ribuan relawan, dan ratusan posko,<br>bahkan ketika sinyal hilang di tengah kerumunan.</h3>

[Tentang](#-tentang-smarthaul) ·
[Fitur](#-fitur-utama) ·
[Arsitektur](#-arsitektur) ·
[Peran](#-peran-pengguna) ·
[Memulai](#-memulai) ·
[Peta jalan](#-peta-jalan) ·
[Kontribusi](#-kontribusi)

</div>

---

## 🕌 Tentang SmartHaul

**SmartHaul** adalah pengembangan dari **mHaul**, sistem relawan yang selama ini dipakai Tim Induk Sekumpul, menjadi platform manajemen haul yang utuh untuk peringatan **Haul Abah Guru Sekumpul** di Martapura, Kalimantan Selatan.

Setiap tahun haul mendatangkan jemaah dari seluruh Nusantara dan mancanegara, dengan jumlah terkini mencapai **5,3 juta orang**. Di balik kekhusyukannya ada kerja besar: relawan yang harus diatur per shift, kantong parkir yang terisi dalam hitungan jam, dapur umum yang memasak ribuan porsi, posko kesehatan, penginapan gratis milik warga, dan rute kendaraan yang berganti antara fase kedatangan dan kepulangan. SmartHaul menyatukan semua itu dalam satu sumber data yang sama.

> *Khidmat untuk jemaah, tertib untuk panitia, ringan untuk relawan.*

### Skala haul tahun ini

| | Perkiraan |
|---|---:|
| 🧕 Jemaah | **5,3 juta** orang |
| 🏍️ Kantong parkir roda 2 | **307.612** |
| 🚗 Kantong parkir roda 4 | **77.106** |
| 🚌 Kantong parkir roda 6+ | **250** |
| ⭐ Kantong parkir VIP | **35** |
| ⛴️ Kapal | **1.070** |

<sub>Angka parkir: infografis "Perkiraan Jumlah Kantong Parkir Sekumpul, Rekapitulasi Data" oleh Media MajelisTV (Desember 2026). Semua angka adalah perkiraan, bukan hasil hitung akhir.</sub>

### Mengapa SmartHaul?

| Tantangan di lapangan | Jawaban SmartHaul |
|---|---|
| Sinyal seluler lumpuh saat puncak acara | Aplikasi **offline-first**: data dicatat di HP, disinkronkan otomatis begitu sinyal kembali |
| Data relawan, parkir, dan logistik tersebar di grup chat dan lembar kerja | Satu basis data terpusat dengan peran dan lingkup data yang jelas |
| Jemaah bingung mencari parkir, posko, dan rute | Halaman publik tanpa login: posko terdekat, parkir yang masih tersedia, rute sesuai warna stiker |
| Laporan kejadian lambat sampai ke koordinator | Laporan dari aplikasi dan WhatsApp masuk ke satu kotak, bisa langsung ditugaskan ke relawan |
| Perencanaan tahun depan mengandalkan ingatan | Data historis per haul sebagai dasar prediksi kebutuhan |

---

## ✨ Fitur Utama

<table>
<tr>
<td width="50%" valign="top">

**👥 Relawan**
Pendaftaran dan verifikasi, impor massal, kartu identitas ber-QR, shift dan penugasan, serta check-in dengan pindai QR.

**🗺️ Struktur lapangan**
Zona koordinasi, posko, dan subposko lengkap dengan frekuensi radio dan titik di peta.

**🚗 Parkir dan lalu lintas**
Kantong parkir (KP) dengan kapasitas bus, mobil, dan motor; pencatat gerbang; jaringan jalur (J) dan persimpangan (P); rute resmi per fase dan per zona stiker.

**📦 Logistik dan dapur umum**
Stok barang dengan ambang minimum, mutasi masuk dan keluar, serta produksi dan penyaluran porsi per dapur.

</td>
<td width="50%" valign="top">

**🚑 Kesehatan**
Data posko kesehatan, nakes, dan ambulans, serta rekap kunjungan agregat tanpa data pribadi pasien.

**🏠 Penginapan dan kebersihan**
Daftar penginapan dengan status tersedia atau penuh, serta kondisi toilet, air wudhu, dan TPS.

**📣 Laporan dan pengumuman**
Laporan kejadian dari aplikasi dan WhatsApp, penugasan tindak lanjut, dan pengumuman yang terbit setelah disetujui manusia.

**📊 Dasbor dan analitik**
Dasbor komando, rekap per zona, ringkasan berbantuan AI, dan prediksi kebutuhan dari data haul sebelumnya.

</td>
</tr>
</table>

---

## 🏗️ Arsitektur

SmartHaul dibangun dalam mode **split backend/frontend** dengan satu kontrak API (`kontrak/openapi.yaml`) sebagai rumah tunggal seluruh endpoint dan payload.

```mermaid
flowchart LR
    subgraph Klien["📱 Aplikasi Flutter (Android · iOS · Web)"]
        UI["UI per peran<br/>Riverpod"] --> DB[("drift / SQLite<br/>antrean offline")]
    end
    subgraph Server["☁️ Backend Laravel"]
        API["REST API /api/v1<br/>Sanctum"] --> PG[("PostgreSQL 16<br/>+ PostGIS")]
        API --> Q["Antrean kerja<br/>(WA, AI, notifikasi)"]
        LP["Landing page publik<br/>(Blade)"] --> API
    end
    DB <-- "sync push / pull" --> API
    WA["WhatsApp Business"] -- webhook --> API
    Jemaah(["🧕 Jemaah"]) --> LP
```

| Lapisan | Teknologi | Catatan |
|---|---|---|
| Backend | Laravel, Sanctum | REST `/api/v1`, otorisasi per peran, organisasi, lalu modul |
| Basis data | PostgreSQL 16 + PostGIS | ID UUID dibuat di perangkat agar aman untuk offline |
| Aplikasi | Flutter, Riverpod, drift | Satu basis kode untuk Android, iOS, dan web |
| Sinkronisasi | `/sync/push`, `/sync/pull` | Stok, parkir, dan porsi dicatat sebagai kejadian sehingga tidak saling menimpa |
| Publik | Landing page Blade + snapshot JSON ber-cache | Tahan lonjakan akses saat hari H |
| Kontrak | OpenAPI 3 | Sumber kebenaran tunggal antara backend dan frontend |

### Prinsip rancangan

- **Offline dulu, sinkron kemudian.** Setiap layar kerja lapangan tetap bisa dipakai tanpa sinyal.
- **Data pribadi dijaga.** NIK disimpan terenkripsi, foto identitas di penyimpanan privat dengan akses tercatat, dan data kesehatan hanya agregat.
- **Data induk tidak dihapus**, cukup dinonaktifkan, sehingga riwayat antartahun tetap utuh.
- **Manusia memegang keputusan.** Draf dari AI, baik balasan WA maupun pengumuman, wajib diverifikasi petugas sebelum terbit.

---

## 👤 Peran Pengguna

| Peran | Lingkup data | Yang bisa dilakukan |
|---|---|---|
| **Admin pusat** (Tim Induk) | Semua zona, organisasi, dan modul | Seluruh menu, pengaturan, dan analitik |
| **Koordinator** | Zona koordinasi atau organisasinya | Kelola relawan dan penugasan, tindak lanjut laporan, pengumuman internal |
| **Petugas modul** | Modul yang ditetapkan di akunnya | Parkir, dapur, kesehatan, atau logistik |
| **Relawan** | Tugas dan laporan miliknya | Lihat tugas, check-in QR, buat laporan |
| **Jemaah** | Data publik | Info haul lewat landing page, tanpa login |

---

## 🚀 Memulai

> [!NOTE]
> Tahap **B1 (fondasi backend) sudah selesai**: login Sanctum, peran dan lingkup data, seeder 638 titik Tim Induk yang tampil di `/peta`, dan `/sync/pull`. Aplikasi Flutter masih berupa paket blueprint dan belum berisi kode.

### Prasyarat

- PHP 8.3+ dan Composer
- PostgreSQL 16 dengan ekstensi PostGIS
- Node.js (untuk aset landing page)
- Flutter SDK kanal stable (begitu paket frontend mulai dikoding)

### Menjalankan backend

```bash
cd backend
cp .env.example .env          # isi koneksi PostgreSQL + PostGIS
composer install
php artisan key:generate
php artisan migrate --seed    # memuat data acuan Tim Induk dari folder data/
php artisan serve
```

### Struktur repositori

```
SmartHaul/
├── kontrak/            # openapi.yaml (97 operasi, rumah tunggal endpoint) + KONTRAK.md
├── backend/            # Laravel API + PostGIS + landing page publik (Blade)
├── frontend/           # Paket blueprint Flutter offline-first (docs 00–27, 26 = token UI)
├── data/               # Data Tim Induk: zona, posko, subposko, penginapan → seeder
├── assets/branding/    # Logo dan banner
├── _PETA_RANCANGAN.html  # Peta Rancangan v3 (32 menu, 40 halaman, 97 rute, 34 tabel, 5 peran)
└── SINTESIS_MHAUL.md   # Keputusan sintesis mHaul → SmartHaul (D1–D7)
```

### Mengembangkan dengan Claude Code

Proyek ini disusun sebagai paket blueprint **VCBD** (mode split). Buka sesi **baru** di `backend/` atau `frontend/` (bukan di root), lalu mulai dengan prompt:

> Baca CLAUDE.md lalu INDEX.md. Untuk task "&lt;nama fitur, mis. F-03 Pencatat gerbang KP&gt;", muat hanya dokumen yang ditunjuk INDEX. Kerjakan sebagai vertical slice, lalu jalankan blok verifikasi di docs/23.

Urutan kerja ada di `backend/docs/03_ROADMAP.md` (B1–B8) dan `frontend/docs/03_ROADMAP.md` (A1–A7). Frontend bisa mulai lebih dulu di atas mock Prism (lihat `kontrak/KONTRAK.md` § Perintah).

### Menjaga konsistensi

- **Satu fakta, satu rumah:** endpoint di `kontrak/openapi.yaml`, tabel di `backend/docs/07`, menu/halaman/token UI di `frontend/docs/26`, peran di `backend/docs/05`.
- **Ubah fakta:** perbarui dokumen pemilik dan `docs/_MANIFEST.json` (lihat `referenced_by`), lalu jalankan `bash scripts/validate.sh` di paket itu dan `bash kontrak/scripts/validate-kontrak.sh` dari root.
- **Ubah kontrak:** diff `openapi.yaml` dulu, lewati gerbang manusia, naikkan versi, pin di kedua manifest, lalu regenerasi kedua sisi.
- Menu, halaman, rute, dan tabel di luar Peta Rancangan v3 tidak boleh ditambah tanpa persetujuan.

**Status validator (2026-12-14):** backend 11/11 PASS · frontend 11/11 PASS · kontrak 8/8 PASS.

---

## 🧭 Peta Jalan

Rilis direncanakan satu kali sebelum haul. Rincian tiap tahap ada di `backend/docs/03_ROADMAP.md` dan `frontend/docs/03_ROADMAP.md`.

- [x] Sintesis kebutuhan dari mHaul dan rancangan 18 fitur
- [x] Kontrak API OpenAPI (v0.1.2, 97 operasi) dan Peta Rancangan v3
- [x] **B1 Fondasi:** login Sanctum, peran dan lingkup, seeder 638 titik Tim Induk, `/sync/pull`
- [ ] **B2 Kejadian offline:** `/sync/push` idempoten, okupansi kantong parkir, snapshot publik
- [ ] **B3 Laporan dan relawan:** alur laporan ber-SLA, verifikasi relawan, kartu PDF, check-in QR
- [ ] **B4 Lalu lintas resmi:** zona stiker, persimpangan, jalur, rute bersambung
- [ ] **B5 Layanan dan logistik:** logistik, dapur, kesehatan, penginapan, kebersihan, dasbor, pengumuman
- [ ] **B6 Landing publik:** halaman jemaah dengan peta dari snapshot, uji beban
- [ ] **B7 AI:** laporan via WhatsApp, ringkasan, prediksi, chatbot publik
- [ ] **B8 Uji lapangan:** uji coba kegiatan kecil (September 2027) dan pembekuan kontrak 1.0.0
- [ ] **A1–A7 Aplikasi Flutter:** fondasi, pencatat KP offline, relawan dan laporan, kejadian lain, dasbor, komunikasi dan AI, uji lapangan

---

## 🎨 Identitas Visual

<img src="assets/branding/logo-mark.svg" alt="Logo SmartHaul" width="120" align="right">

Logo SmartHaul berpusat pada huruf **ح** (*ḥā'*), huruf pertama kata **حول** (*ḥaul*). Huruf itu dibingkai bintang delapan (*rub' al-hizb*) dan cincin ornamen daun, motif yang lazim dalam seni hias islami.

| Warna | Kode | Makna |
|---|---|---|
| 🟩 Hijau | `#0B6B3A` | Keteduhan, majelis, dan tradisi |
| 🟨 Kuning emas | `#F4B400` | Kemuliaan dan cahaya ilmu |
| 🟥 Merah | `#C62828` | Semangat khidmat para relawan |

Berkas tersedia dalam format SVG dan PNG di [`assets/branding/`](assets/branding/).

---

## 🤝 Kontribusi

SmartHaul dikembangkan atas tugas **Tim Induk Sekumpul**. Masukan dari relawan, koordinator, dan mitra sangat kami harapkan.

1. Buka *issue* untuk melaporkan masalah atau mengusulkan fitur.
2. Untuk perubahan kode, buat *branch* dari `main` dan ajukan *pull request*.
3. Perubahan endpoint wajib dimulai dari `kontrak/openapi.yaml`.

---

## 📄 Lisensi

Dirilis di bawah [Lisensi MIT](LICENSE). © 2026 Syamsuddin, S.Pd, MM, GCIO.

<div align="center">

<br>

<img src="assets/branding/logo-horizontal.svg" alt="SmartHaul" width="280">

<sub>Dibuat dengan 💚 untuk jemaah Haul Abah Guru Sekumpul</sub>

</div>
