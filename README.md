<div align="center">

<img src="assets/branding/banner.svg" alt="SmartHaul — Platform digital manajemen haul Abah Guru Sekumpul" width="100%">

<br><br>

<a href="#-peta-jalan"><img src="https://img.shields.io/badge/tahap-B1%20fondasi%20selesai-F4B400?style=for-the-badge&labelColor=064424" alt="Tahap B1 fondasi selesai"></a>
<a href="#-arsitektur"><img src="https://img.shields.io/badge/offline-first-C62828?style=for-the-badge&labelColor=064424" alt="Offline-first"></a>
<a href="#-tentang-smarthaul"><img src="https://img.shields.io/badge/jemaah-5,3%20juta-C62828?style=for-the-badge&labelColor=064424" alt="5,3 juta jemaah"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/lisensi-MIT-0B6B3A?style=for-the-badge&labelColor=064424" alt="Lisensi MIT"></a>

<br>

<a href="https://github.com/Syamsuddin/SmartHaul/commits"><img src="https://img.shields.io/github/last-commit/Syamsuddin/SmartHaul?style=flat-square&color=0B6B3A&labelColor=064424&label=commit%20terakhir" alt="Commit terakhir"></a>
<a href="https://github.com/Syamsuddin/SmartHaul/issues"><img src="https://img.shields.io/github/issues/Syamsuddin/SmartHaul?style=flat-square&color=C62828&labelColor=064424&label=issue" alt="Issue terbuka"></a>
<a href="https://github.com/Syamsuddin/SmartHaul/stargazers"><img src="https://img.shields.io/github/stars/Syamsuddin/SmartHaul?style=flat-square&color=F4B400&labelColor=064424&label=bintang" alt="Bintang"></a>
<img src="https://img.shields.io/github/languages/top/Syamsuddin/SmartHaul?style=flat-square&color=777BB4&labelColor=064424" alt="Bahasa utama">

<br>

<img src="https://img.shields.io/badge/PHP-8.3+-777BB4?style=flat-square&logo=php&logoColor=white" alt="PHP 8.3+">
<img src="https://img.shields.io/badge/Laravel-13-FF2D20?style=flat-square&logo=laravel&logoColor=white" alt="Laravel 13">
<img src="https://img.shields.io/badge/Sanctum-4.0-FF2D20?style=flat-square&logo=laravel&logoColor=white" alt="Sanctum 4.0">
<img src="https://img.shields.io/badge/PostgreSQL-16-4169E1?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL 16">
<img src="https://img.shields.io/badge/PostGIS-magellan-2F6F8F?style=flat-square&logo=postgresql&logoColor=white" alt="PostGIS via laravel-magellan">
<img src="https://img.shields.io/badge/Flutter-stable-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter stable">
<img src="https://img.shields.io/badge/Riverpod-00B4AB?style=flat-square" alt="Riverpod">
<img src="https://img.shields.io/badge/drift%20(SQLite)-003B57?style=flat-square&logo=sqlite&logoColor=white" alt="drift / SQLite">
<img src="https://img.shields.io/badge/OpenAPI-v0.1.2%20·%2097%20operasi-6BA539?style=flat-square&logo=openapiinitiative&logoColor=white" alt="Kontrak OpenAPI v0.1.2, 97 operasi">
<img src="https://img.shields.io/badge/Android%20·%20iOS%20·%20Web-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android, iOS, Web">

<h3>Satu aplikasi untuk menata 5,3 juta jemaah, ribuan relawan, dan ratusan posko,<br>bahkan ketika sinyal hilang di tengah kerumunan.</h3>

<sub>

[Tentang](#-tentang-smarthaul) ·
[Fitur](#-fitur-utama) ·
[Arsitektur](#-arsitektur) ·
[Peran](#-peran-pengguna) ·
[Data](#-model-data) ·
[API](#-api) ·
[Memulai](#-memulai) ·
[Uji](#-pengujian-dan-ci) ·
[Peta jalan](#-peta-jalan) ·
[Kontribusi](#-kontribusi)

</sub>

</div>

---

## Daftar Isi

<table>
<tr><td valign="top" width="33%">

**Mengenal**
- [Tentang SmartHaul](#-tentang-smarthaul)
- [Angka kunci](#-angka-kunci)
- [Mengapa SmartHaul](#-mengapa-smarthaul)
- [Fitur utama](#-fitur-utama)

</td><td valign="top" width="33%">

**Teknis**
- [Arsitektur](#-arsitektur)
- [Peran pengguna](#-peran-pengguna)
- [Model data](#-model-data)
- [API](#-api)
- [Memulai](#-memulai)
- [Pengujian dan CI](#-pengujian-dan-ci)

</td><td valign="top" width="33%">

**Proyek**
- [Keamanan dan privasi](#-keamanan-dan-privasi)
- [Peta jalan](#-peta-jalan)
- [Cara kerja repo](#-cara-kerja-repo)
- [Kontribusi](#-kontribusi)
- [Identitas visual](#-identitas-visual)
- [Lisensi](#-lisensi)

</td></tr>
</table>

---

## 🕌 Tentang SmartHaul

**SmartHaul** adalah pengembangan dari **mHaul**, sistem relawan yang selama ini dipakai Tim Induk Sekumpul, menjadi platform manajemen haul yang utuh untuk peringatan **Haul Abah Guru Sekumpul** di Martapura, Kalimantan Selatan.

Setiap tahun haul mendatangkan jemaah dari seluruh Nusantara dan mancanegara, dengan jumlah terkini mencapai **5,3 juta orang**. Di balik kekhusyukannya ada kerja besar: relawan yang harus diatur per shift, kantong parkir yang terisi dalam hitungan jam, dapur umum yang memasak ribuan porsi, posko kesehatan, penginapan gratis milik warga, dan rute kendaraan yang berganti antara fase kedatangan dan kepulangan.

Pekerjaan itu selama ini hidup di grup percakapan, lembar kerja, dan ingatan orang. SmartHaul memindahkannya ke **satu sumber data yang sama** — lalu memastikan data itu tetap bisa dicatat ketika menara seluler menyerah di puncak acara.

> *Khidmat untuk jemaah, tertib untuk panitia, ringan untuk relawan.*

---

## 📊 Angka kunci

<div align="center">

| 5,3 juta | 638 | 97 | 37 | 5 |
|:---:|:---:|:---:|:---:|:---:|
| jemaah per haul | titik lapangan terpetakan | operasi API terkontrak | tabel basis data | peran pengguna |

</div>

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

### Data acuan yang sudah masuk seeder

Termuat dari folder `data/` dan tampil di `/peta`:

| Berkas | Isi | Jumlah |
|---|---|---:|
| `data/zona.csv` | Zona koordinasi radio (ZONA 1 … ZONA AIR) | 10 |
| `data/posko.csv` | Posko koordinasi | 400 |
| `data/subposko.csv` | Subposko turunan | 164 |
| `data/penginapan.csv` | Penginapan gratis milik warga | 74 |
| `data/relawan-sekumpul.geojson` | Gabungan titik lapangan | **638** |

---

## 💡 Mengapa SmartHaul

| Tantangan di lapangan | Jawaban SmartHaul |
|---|---|
| Sinyal seluler lumpuh saat puncak acara | Aplikasi **offline-first**: data dicatat di HP, disinkronkan otomatis begitu sinyal kembali |
| Data relawan, parkir, dan logistik tersebar di grup chat dan lembar kerja | Satu basis data terpusat dengan peran dan lingkup data yang jelas |
| Jemaah bingung mencari parkir, posko, dan rute | Halaman publik tanpa login: posko terdekat, parkir yang masih tersedia, rute sesuai warna stiker |
| Laporan kejadian lambat sampai ke koordinator | Laporan dari aplikasi dan WhatsApp masuk ke satu kotak, bisa langsung ditugaskan |
| Dua petugas mencatat stok yang sama, satu menimpa yang lain | Stok, parkir, dan porsi dicatat sebagai **mutasi** (kejadian bertanda), bukan angka yang ditimpa |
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

    style API fill:#0B6B3A,color:#fff,stroke:#064424
    style PG fill:#F4B400,color:#064424,stroke:#C8950A
    style DB fill:#F4B400,color:#064424,stroke:#C8950A
    style WA fill:#C62828,color:#fff,stroke:#8E1C1C
```

| Lapisan | Teknologi | Catatan |
|---|---|---|
| Backend | Laravel 13, Sanctum 4 | REST `/api/v1`, otorisasi per peran, organisasi, lalu modul |
| Basis data | PostgreSQL 16 + PostGIS (`clickbar/laravel-magellan`) | ID UUID dibuat di perangkat agar aman untuk offline |
| Aplikasi | Flutter, Riverpod, drift | Satu basis kode untuk Android, iOS, dan web |
| Sinkronisasi | `/sync/push`, `/sync/pull` | Stok, parkir, dan porsi dicatat sebagai kejadian sehingga tidak saling menimpa |
| Publik | Landing page Blade + snapshot JSON ber-cache | Tahan lonjakan akses saat hari H |
| Kontrak | OpenAPI 3.0.3 | Sumber kebenaran tunggal antara backend dan frontend |

### Mengapa offline-first bukan sekadar label

Di puncak haul, ratusan ribu perangkat berebut menara yang sama. Petugas gerbang parkir tetap harus bisa menekan tombol "masuk 1 bus". Karena itu setiap pencatatan lapangan adalah **mutasi ber-`client_uuid`** yang antre di perangkat, lalu dikirim saat sinyal pulih — idempoten, jadi kiriman ganda tidak menggandakan angka.

```mermaid
sequenceDiagram
    participant P as Petugas gerbang
    participant A as Aplikasi (drift)
    participant S as API SmartHaul
    participant D as PostgreSQL

    P->>A: Catat "1 bus masuk KP-07"
    A->>A: Simpan mutasi + client_uuid ke antrean lokal
    Note over A,S: 📵 sinyal hilang — pekerjaan jalan terus
    P->>A: Catat 12 kejadian berikutnya
    Note over A,S: 📶 sinyal kembali
    A->>S: POST /sync/push (13 mutasi)
    S->>D: Tulis mutasi yang client_uuid-nya belum ada
    D-->>S: 13 diterima, 0 duplikat
    S-->>A: Tanda terima per client_uuid
    A->>A: Hapus dari antrean
    A->>S: GET /sync/pull (perubahan dari perangkat lain)
    S-->>A: Delta terbaru
```

### Prinsip rancangan

- **Offline dulu, sinkron kemudian.** Setiap layar kerja lapangan tetap bisa dipakai tanpa sinyal.
- **Data pribadi dijaga.** NIK disimpan terenkripsi, foto identitas di penyimpanan privat dengan akses tercatat, dan data kesehatan hanya agregat.
- **Data induk tidak dihapus**, cukup dinonaktifkan, sehingga riwayat antartahun tetap utuh.
- **Manusia memegang keputusan.** Draf dari AI, baik balasan WA maupun pengumuman, wajib diverifikasi petugas sebelum terbit.
- **Kontrak menang.** Backend tak sesuai kontrak = bug backend. Frontend berasumsi di luar kontrak = bug frontend.

---

## 👤 Peran Pengguna

| Peran | Lingkup data | Yang bisa dilakukan |
|---|---|---|
| **Admin pusat** (Tim Induk) | Semua zona, organisasi, dan modul | Seluruh menu, pengaturan, dan analitik |
| **Koordinator** | Zona koordinasi atau organisasinya | Kelola relawan dan penugasan, tindak lanjut laporan, pengumuman internal |
| **Petugas modul** | Modul yang ditetapkan di akunnya | Parkir, dapur, kesehatan, atau logistik |
| **Relawan** | Tugas dan laporan miliknya | Lihat tugas, check-in QR, buat laporan |
| **Jemaah** | Data publik | Info haul lewat landing page, tanpa login |

Lingkup data ditegakkan di lapisan kueri, bukan hanya di menu — diuji oleh `LingkupTest` dan `AntiBocorTest`.

---

## 🗃️ Model Data

**22 model Eloquent** di atas **37 tabel**, dikelompokkan sesuai lima berkas migrasi domain:

| Migrasi | Model | Tabel pendukung tanpa model |
|---|---|---|
| `create_struktur_tables` | `Haul` · `Organisasi` · `ZonaKoordinasi` · `Posko` · `Subposko` · `RefKecamatan` · `RefDesaKelurahan` · `Pengguna` · `LogAudit` | — |
| `create_relawan_tables` | `Relawan` · `Penugasan` | — |
| `create_lalu_lintas_tables` | `ZonaStiker` · `Persimpangan` · `Jalur` · `KantongParkir` | `kondisi_jalur` · `rute` · `rute_jalur` · `mutasi_parkir` |
| `create_layanan_tables` | `Barang` · `Dapur` · `PoskoKesehatan` · `Penginapan` · `FasilitasKebersihan` | `mutasi_logistik` · `produksi_dapur` · `kunjungan_kesehatan` · `kondisi_fasilitas` |
| `create_laporan_ai_sync_tables` | `Laporan` · `Pengumuman` | `pesan_wa` · `ringkasan_ai` · `prediksi` · `data_historis` · `pemakaian_ai` · `sync_perangkat` · `sync_penolakan` |

Tabel mutasi (`mutasi_parkir`, `mutasi_logistik`, `produksi_dapur`) sengaja berdiri sendiri: angka terisi dan stok selalu dihitung dari kejadian, tidak pernah ditimpa.

<details>
<summary><strong>Glosarium — istilah yang mudah tertukar</strong></summary>

<br>

| Istilah | Makna | Jangan dicampur dengan |
|---|---|---|
| **Haul** | Satu periode penyelenggaraan, punya `fase_aktif` | — |
| **Zona koordinasi** | Wilayah koordinasi radio Tim Induk; menaungi posko | Zona stiker |
| **Zona stiker** | Warna stiker kendaraan (biru/merah/kuning) yang menentukan rute dan KP | Zona koordinasi |
| **Posko / subposko** | Pos koordinasi Tim Induk dan turunannya | Posko kesehatan, kantong parkir |
| **Organisasi** | Pihak luar Tim Induk: mitra atau kontingen daerah lain | Zona koordinasi |
| **Persimpangan (P)** | Titik sambung jalur utama | — |
| **Jalur (J)** | Ruas fisik antara dua P; arah tidak melekat pada J | Rute |
| **Rute** | Urutan J per fase × zona stiker, dari rencana resmi | Jalur |
| **Kantong parkir (KP)** | Area parkir berkapasitas Bus/R4/R2, milik satu zona stiker | Posko |
| **Fase** | `kedatangan` atau `kepulangan` | — |
| **Mutasi** | Kejadian bertanda (+/−) ber-`client_uuid`; stok selalu turunan | — |
| **Laporan** | Kejadian lapangan, siklus `baru → ditugaskan → ditangani → selesai` | Rekap |
| **Rekap** | Agregat untuk pelaporan | Laporan |
| **Snapshot publik** | JSON ber-cache untuk jemaah, kolom tampilan saja | `/peta` (internal, ber-token) |

Glosarium lengkap: [`kontrak/KONTRAK.md`](kontrak/KONTRAK.md).

</details>

---

## 📡 API

Seluruh permukaan API hidup di [`kontrak/openapi.yaml`](kontrak/openapi.yaml) — **97 operasi**, versi **0.1.2**. Path yang tidak ada di sana dianggap tidak ada.

**Server**

| Lingkungan | URL |
|---|---|
| Dev lokal | `http://localhost:8000/api/v1` |
| Produksi | `https://api.smarthaul.timinduksekumpul.com/api/v1` |

**Sudah berjalan (tahap B1) — 5 dari 97 operasi**

| Metode | Endpoint | Auth | Keterangan |
|---|---|:---:|---|
| `POST` | `/auth/login` | — | Masuk, mengembalikan token Sanctum. Dibatasi `throttle:masuk` |
| `POST` | `/auth/logout` | ✅ | Cabut token aktif |
| `GET` | `/me` | ✅ | Profil, peran, dan lingkup data pengguna |
| `GET` | `/sync/pull` | ✅ | Tarik delta data acuan untuk cache lokal |
| `GET` | `/peta` | ✅ | 638 titik lapangan Tim Induk (internal, ber-token) |

> [!NOTE]
> 92 operasi sisanya sudah terkontrak dan tervalidasi, tetapi belum diimplementasikan. Urutannya mengikuti tahap B2–B7 di [peta jalan](#-peta-jalan).

<details>
<summary><strong>Contoh: masuk lalu menarik titik peta</strong></summary>

```bash
TOKEN=$(curl -s -X POST http://localhost:8000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@smarthaul.test","password":"password"}' \
  | python3 -c "import sys,json; print(json.load(sys.stdin)['data']['token'])")
```

```bash
curl -s http://localhost:8000/api/v1/peta \
  -H "Authorization: Bearer $TOKEN" \
  -H "Accept: application/json"
```

</details>

---

## 🚀 Memulai

> [!NOTE]
> Tahap **B1 (fondasi backend) sudah selesai**: login Sanctum, peran dan lingkup data, seeder 638 titik Tim Induk yang tampil di `/peta`, dan `/sync/pull`. Aplikasi Flutter masih berupa paket blueprint dan **belum berisi kode**.

### Prasyarat

| Perangkat | Versi |
|---|---|
| PHP | 8.3+ |
| Composer | 2.x |
| PostgreSQL | 16, dengan ekstensi **PostGIS** aktif |
| Node.js | untuk aset landing page |
| Flutter SDK | kanal stable — baru diperlukan saat paket frontend mulai dikoding |

### Menjalankan backend

```bash
cd backend
```

```bash
cp .env.example .env          # isi koneksi PostgreSQL + PostGIS
```

```bash
composer install && php artisan key:generate
```

```bash
php artisan migrate --seed    # memuat data acuan Tim Induk dari folder data/
```

```bash
php artisan serve
```

Buka **http://localhost:8000/peta** untuk melihat 638 titik Tim Induk.

> [!CAUTION]
> Pastikan ekstensi PostGIS benar-benar aktif pada basis data (`CREATE EXTENSION IF NOT EXISTS postgis;`) sebelum `migrate`. Tanpa itu migrasi kolom geometri akan gagal.

### Struktur repositori

```
SmartHaul/
├── kontrak/              # openapi.yaml (97 operasi) + KONTRAK.md + scripts/
├── backend/              # Laravel API + PostGIS + landing page publik (Blade)
│   ├── app/Models/       # 22 model Eloquent
│   ├── database/         # 5 migrasi domain + seeder data Tim Induk
│   ├── docs/             # Paket blueprint VCBD 00–27
│   └── tests/            # Feature: Auth, Lingkup, AntiBocor, Kontrak, Peta, Seeder, Sync
├── frontend/             # Paket blueprint Flutter offline-first (docs 00–27)
├── data/                 # Zona, posko, subposko, penginapan → seeder
├── assets/branding/      # Logo, lockup, favicon, banner
├── _PETA_RANCANGAN.html  # Peta Rancangan v3 (32 menu, 40 halaman, 97 rute, 34 tabel, 5 peran)
└── SINTESIS_MHAUL.md     # Keputusan sintesis mHaul → SmartHaul (D1–D7)
```

---

## 🧪 Pengujian dan CI

```bash
cd backend && php artisan test
```

| Berkas uji | Yang dijaga |
|---|---|
| `AuthTest` | Login, logout, pembatasan percobaan masuk |
| `LingkupTest` | Pengguna hanya melihat data dalam lingkupnya |
| `AntiBocorTest` | Tidak ada kebocoran data antarzona atau antarorganisasi |
| `KontrakTest` | Respons API sesuai `openapi.yaml` |
| `PetaTest` | Endpoint `/peta` dan bentuk GeoJSON-nya |
| `SeederTest` | 638 titik acuan termuat utuh |
| `SyncTest` | `/sync/pull` dan perilaku delta |

**Alur otomatis** — [`.github/workflows/ci.yml`](.github/workflows/ci.yml), berjalan pada setiap `pull_request`, pada `push` ke `main`, dan pada tag rilis `v*`. CI adalah gerbang langkah 1 `docs/25_RELEASE_CHECKLIST.md`: semuanya harus hijau sebelum merge ke `main`.

| Job | Langkah |
|---|---|
| **Backend (PHP 8.3 + PostGIS)** | `composer install` · `php artisan migrate` di atas layanan `postgis/postgis:16-3.4` · `php artisan test` (termasuk Kontrak dan AntiBocor) · `vendor/bin/pint --test` · `vendor/bin/phpstan analyse` level 6 |
| **Konsistensi blueprint** | validator paket backend, validator paket frontend, dan gerbang lintas-paket pin versi kontrak |

**Validator paket** — jalankan sebelum mengajukan perubahan. Dua yang pertama **harus dijalankan dari dalam foldernya** (sama seperti `working-directory: backend` di CI); dijalankan dari akar, keduanya gagal mencari `CLAUDE.md`:

```bash
(cd backend && bash scripts/validate.sh)
```

```bash
(cd frontend && bash scripts/validate.sh)
```

Gerbang lintas-paket justru sebaliknya — dijalankan dari akar monorepo:

```bash
bash kontrak/scripts/validate-kontrak.sh
```

Status terakhir (2026-12-14): **backend 11/11 PASS · frontend 11/11 PASS · kontrak 8/8 PASS**.

---

## 🔒 Keamanan dan Privasi

Haul melibatkan data ratusan ribu orang. Beberapa keputusan dikunci sejak awal:

| Aspek | Keputusan |
|---|---|
| NIK relawan | Disimpan terenkripsi, tidak pernah ikut di respons daftar |
| Foto identitas | Penyimpanan privat, setiap akses tercatat di `LogAudit` |
| Data kesehatan | Hanya agregat kunjungan — tidak ada rekam medis atau identitas pasien |
| Lingkup data | Ditegakkan di lapisan kueri, diuji `LingkupTest` dan `AntiBocorTest` |
| Snapshot publik | Hanya kolom tampilan, terpisah dari endpoint internal `/peta` |
| Keluaran AI | Draf saja; wajib lewat verifikasi manusia sebelum terbit |
| Data induk | Tidak dihapus, hanya dinonaktifkan, agar riwayat antartahun utuh |

Menemukan celah keamanan? Jangan buka issue publik — hubungi pemelihara lebih dulu lewat [profil GitHub](https://github.com/Syamsuddin).

---

## 🧭 Peta Jalan

Rilis direncanakan satu kali sebelum haul. Rincian tiap tahap ada di `backend/docs/03_ROADMAP.md` dan `frontend/docs/03_ROADMAP.md`.

### Backend

| Tahap | Isi | Status |
|---|---|:---:|
| — | Sintesis kebutuhan dari mHaul dan rancangan 18 fitur | ✅ |
| — | Kontrak API OpenAPI (v0.1.2, 97 operasi) dan Peta Rancangan v3 | ✅ |
| **B1** | Fondasi: login Sanctum, peran dan lingkup, seeder 638 titik, `/sync/pull` | ✅ |
| **B2** | Kejadian offline: `/sync/push` idempoten, okupansi KP, snapshot publik | ⬜ |
| **B3** | Laporan dan relawan: alur ber-SLA, verifikasi, kartu PDF, check-in QR | ⬜ |
| **B4** | Lalu lintas resmi: zona stiker, persimpangan, jalur, rute bersambung | ⬜ |
| **B5** | Layanan dan logistik: dapur, kesehatan, penginapan, kebersihan, dasbor | ⬜ |
| **B6** | Landing publik: halaman jemaah dari snapshot, uji beban | ⬜ |
| **B7** | AI: laporan via WhatsApp, ringkasan, prediksi, chatbot publik | ⬜ |
| **B8** | Uji lapangan pada kegiatan kecil (September 2027), pembekuan kontrak 1.0.0 | ⬜ |

### Aplikasi Flutter

| Tahap | Isi | Status |
|---|---|:---:|
| **A1–A7** | Fondasi, pencatat KP offline, relawan dan laporan, kejadian lain, dasbor, komunikasi dan AI, uji lapangan | ⬜ |

Frontend dapat mulai lebih dulu di atas mock Prism — lihat `kontrak/KONTRAK.md` § Perintah.

---

## 🛠️ Cara Kerja Repo

Proyek ini disusun sebagai paket blueprint **VCBD** (mode split). Buka sesi **baru** di `backend/` atau `frontend/` (bukan di root), lalu mulai dengan prompt:

> Baca CLAUDE.md lalu INDEX.md. Untuk task "&lt;nama fitur, mis. F-03 Pencatat gerbang KP&gt;", muat hanya dokumen yang ditunjuk INDEX. Kerjakan sebagai vertical slice, lalu jalankan blok verifikasi di docs/23.

**Satu fakta, satu rumah**

| Fakta | Rumahnya |
|---|---|
| Endpoint dan payload | `kontrak/openapi.yaml` |
| Tabel dan kolom | `backend/docs/07` |
| Menu, halaman, token UI | `frontend/docs/26` |
| Peran dan lingkup | `backend/docs/05` |

**Mengubah fakta:** perbarui dokumen pemiliknya dan `docs/_MANIFEST.json` (lihat `referenced_by`), lalu jalankan validator paket itu.

**Mengubah kontrak:** diff `openapi.yaml` dulu → gerbang manusia → naikkan versi → pin di kedua manifest → regenerasi kedua sisi.

> [!WARNING]
> Menu, halaman, rute, dan tabel di luar Peta Rancangan v3 tidak boleh ditambah tanpa persetujuan. Menambah path langsung di `routes/api.php` tanpa lewat gerbang kontrak adalah pelanggaran `docs/20` butir 2.

---

## 🤝 Kontribusi

SmartHaul dikembangkan atas tugas **Tim Induk Sekumpul**. Masukan dari relawan, koordinator, dan mitra sangat kami harapkan — terutama dari yang pernah berdiri di gerbang parkir jam tiga pagi.

1. Buka *issue* untuk melaporkan masalah atau mengusulkan fitur.
2. Untuk perubahan kode, buat *branch* dari `main` dan ajukan *pull request*.
3. Perubahan endpoint **wajib dimulai** dari `kontrak/openapi.yaml`, bukan dari kode.
4. Jalankan ketiga validator dan `php artisan test` sebelum mengajukan PR.

---

## 🎨 Identitas Visual

<img src="assets/branding/logo-app.svg" alt="Logo SmartHaul" width="120" align="right">

Logo SmartHaul berpusat pada huruf **ح** (*ḥā'*), huruf pertama kata **حول** (*ḥaul*), dibingkai **bintang delapan** (*rub' al-hizb*) — motif yang lazim dalam seni hias islami dan, kebetulan yang menyenangkan, juga melambangkan delapan arah mata angin.

Tersedia dua bentuk, dengan huruf yang sama persis:

| Bentuk | Berkas | Untuk |
|---|---|---|
| **Seal** — bundar, ornamen penuh | `logo-mark.svg` · `logo-horizontal.svg` | Dokumen resmi, sertifikat, spanduk, cetak besar |
| **App** — bintang delapan, geometris | `logo-app.svg` · `lockup-light.svg` · `lockup-dark.svg` | Antarmuka, ikon aplikasi, README, media sosial |
| **Mono** | `logo-app-mono-dark.svg` · `logo-app-mono-light.svg` | Satu warna, stempel, sablon |
| **Favicon** | `favicon.svg` · `favicon.ico` · `apple-touch-icon.png` | Peramban dan layar beranda — disederhanakan agar tetap terbaca di 16px |

<div align="center">
<img src="assets/branding/lockup-light.svg" alt="Lockup SmartHaul terang" width="420">
</div>

| Warna | Kode | Makna |
|---|---|---|
| 🟩 Hijau | `#0B6B3A` | Keteduhan, majelis, dan tradisi |
| 🟩 Hijau tua | `#064424` | Latar gelap dan teks utama |
| 🟨 Kuning emas | `#F4B400` | Kemuliaan dan cahaya ilmu |
| 🟥 Merah | `#C62828` | Semangat khidmat para relawan |

**Aturan pakai:** sisakan ruang kosong di sekeliling logo minimal selebar satu titik bintang, jangan mengubah proporsi, dan jangan menukar warna di luar palet di atas. Semua berkas ada di [`assets/branding/`](assets/branding/).

---

## 📄 Lisensi

Dirilis di bawah [Lisensi MIT](LICENSE). © 2026 Syamsuddin, S.Pd, MM, GCIO.

---

<div align="center">

<img src="assets/branding/logo-horizontal.svg" alt="SmartHaul" width="280">

<br>

<sub>Dibuat dengan 💚 untuk jemaah Haul Abah Guru Sekumpul</sub>

<br><br>

<sub>Kalau repo ini bermanfaat, beri ⭐ — biar lebih mudah ditemukan panitia haul lain.</sub>

</div>
