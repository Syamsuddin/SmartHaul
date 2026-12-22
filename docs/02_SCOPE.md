# 02 — SCOPE

Plafon = Peta Rancangan v3 yang disetujui 2026-12-14: **32 menu · 41 submenu · 40 halaman · 97 operasi API · 37 tabel · 5 peran**. Menambah satu baris pun = Mode Pembaruan + persetujuan Pak Syams.

## In-scope
| Bagian | Isi |
|---|---|
| Kontrak | 97 operasi `kontrak/openapi.yaml`, tidak lebih |
| Backend | 37 tabel docs/07; impor data Tim Induk (10 zona koordinasi, 400 posko, 164 subposko, 74 penginapan); job antrean; 2 halaman publik (Info haul, Tanya SmartHaul) |
| Frontend | 38 halaman Flutter untuk 4 peran ber-login; antrean offline; peta; pemindai QR; notifikasi |
| Mutu | Uji kontrak, uji anti-kebocoran, uji offline, uji beban snapshot |

## Out-of-scope (eksplisit)
- Donasi/pembayaran online; keuangan dan akuntansi panitia.
- Pelacakan GPS jemaah perorangan; pencatatan pelat nomor.
- Analitik CCTV/video (hanya tautan keluar ke cctv.banjarkab.go.id).
- Rekam medis perorangan; kesehatan hanya agregat per jam.
- Penentuan atau usulan rute oleh sistem; rute adalah keputusan Polres/Dishub yang dimuat admin.
- Registrasi relawan mandiri oleh publik; pendaftaran lewat koordinator.
- Dasbor Blade; halaman publik dalam Flutter; render PDF kartu di klien.
- Endpoint DELETE data induk (pakai `aktif=false`).
- Peta offline penuh (tile dipaketkan); multi-bahasa; tema gelap kustom; tema per organisasi.
- Memanggil Claude, WhatsApp, atau FCM admin dari aplikasi klien.

## Asumsi
- [ASUMSI] Haul ke-23 ≈ 2 Desember 2027 (5 Rajab 1449 H), belum ditetapkan resmi.
- [ASUMSI] Domain, sertifikat, dan akun store disediakan Tim Induk; CDN di depan snapshot opsional.
- [ASUMSI] Dasbor web selalu bersinyal (online-only).
- [ASUMSI] Sinkron tiap 2 menit saat ada sinyal dan segera saat konektivitas kembali.

## Terbuka (perlu jawaban Tim Induk atau Pak Syams)
| Kode | Pertanyaan | Dampak bila tertunda |
|---|---|---|
| T-02 | Izin Tim Induk atas data posko/penginapan yang sudah berada di repo publik | Risiko publikasi tanpa izin |
| T-03 | Format resmi kartu identitas dan isi rekap | Kartu/rekap memakai rancangan sementara |
| T-04 | Nama tiga pelaksanaan lama (id 2, 3, 4) → `haul.ke` | Data historis tidak bisa dipetakan |
| T-05 | Portal parkir dan poskes lama: digantikan, atau membaca snapshot selama transisi | Risiko dua angka keterisian |
| T-06 | Nomor WA Business resmi dan anggaran per percakapan | F-12 hanya jalan dengan layanan palsu |
| T-07 | Penyedia tile peta untuk hari H (docs/16 § Jebakan) | Peta bisa diblokir saat puncak |
| T-08 | Ikon aplikasi, nama paket, dan warna: tetap `#00695C` atau ikut logo `#0B6B3A` | Rilis store; perubahan token docs/26 |
| T-09 | Kunci reCAPTCHA untuk login web | Login dasbor produksi ditolak |
