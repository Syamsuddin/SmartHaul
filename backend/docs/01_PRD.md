# 01 — PRD

Pemilik fitur & user story. Kriteria terima per fitur: docs/23. Endpoint per fitur: `../kontrak/openapi.yaml` (`x-asal`).

## Fitur (semua MVP, dirilis bersama untuk Haul ke-23; urutan pengerjaan di docs/03)
| ID | Fitur | Isi sisi backend |
|---|---|---|
| F-16 | Struktur & akun | haul (periode), zona_koordinasi, posko, subposko, organisasi mitra, pengguna+peran+modul, master wilayah, log_audit; seeder data Tim Induk |
| F-17 | Sinkronisasi offline | `/sync/push` idempoten per `client_uuid` (batch ≤ 500), `/sync/pull` delta per lingkup |
| F-01 | Relawan | registrasi (NIK terenkripsi, foto privat), verifikasi calon→aktif/ditolak, penugasan ke posko/subposko, check-in QR, kartu PDF, impor CSV |
| F-03 | Kantong parkir | KP per zona stiker, kapasitas Bus/R4/R2, mutasi per stiker terlihat, terisi turunan, rekap kendaraan |
| F-05 | Lalu lintas | zona_stiker per haul, persimpangan, jalur, rute resmi per fase dengan `dasar_resmi`, validasi bersambung, kondisi jalur |
| F-06 | Pusat laporan | laporan jenis/prioritas/status, tugaskan relawan, SLA 15 menit, data anak hilang dihapus 30 hari |
| F-02 | Logistik | barang, ambang, mutasi, stok turunan, notifikasi di bawah ambang |
| F-04 | Dapur | dapur, produksi & penyaluran per kejadian |
| F-07 | Kesehatan | posko kesehatan, nakes, ambulans, kunjungan agregat per jam |
| F-08 | Penginapan | lokasi, kapasitas, status tersedia/penuh/tutup |
| F-09 | Kebersihan | toilet/air wudhu/TPS + kondisi |
| F-11 | Komando | `/dasbor`, `/peta` GeoJSON internal, `/laporan/rekap` json/xlsx |
| F-18 | Pengumuman | draf→terbit (publik: admin + konfirmasi), push FCM per sasaran |
| F-10 | Info publik | `/publik/snapshot` ber-cache + landing Blade ringan (intro, hero, kartu fasilitas, peta Leaflet, tautan CCTV) |
| F-12 | AI laporan WA | webhook Meta, antrean, draf terstruktur, verifikasi petugas |
| F-13 | AI ringkasan | ringkasan & rekomendasi per lingkup, antrean, batas biaya |
| F-14 | Prediksi | statistik dari data_historis; AI hanya menjelaskan |
| F-15 | Chatbot jemaah | `/publik/chat` rate-limited, jawaban dari snapshot + FAQ |

## User story inti
- Sebagai **petugas gerbang KP**, saya ingin mencatat Bus/R4/R2 per stiker dengan satu ketukan saat tanpa sinyal, agar keterisian KP benar setelah sinkron tanpa menggandakan angka.
- Sebagai **koordinator zona**, saya ingin memverifikasi relawan dan mencetak kartunya, agar relawan dikenali dan bisa check-in lewat QR.
- Sebagai **admin Tim Induk**, saya ingin memuat rute resmi Polres/Dishub per fase dan zona stiker beserta nomor suratnya, agar jemaah dan petugas memegang arahan yang sama.
- Sebagai **petugas laporan**, saya ingin pesan WA menjadi draf laporan yang tinggal saya verifikasi, agar anak hilang ditugaskan ≤ 15 menit.
- Sebagai **jemaah**, saya ingin memilih warna stiker lalu melihat rute dan KP yang masih tersedia, tanpa akun dan tanpa membebani server.
- Sebagai **admin**, saya ingin rekap Bus/R4/R2, porsi, dan logistik tersimpan per haul, agar haul berikutnya direncanakan dari data.

## Non-fungsional
Snapshot publik dilayani dari cache (target 2.000 req/detik di CDN/Nginx, origin ≤ 2 req/menit); `/sync/push` 500 item ≤ 3 detik; p95 API ber-token ≤ 400 ms; data pribadi sesuai UU PDP 27/2022 (docs/21); semua modul berjalan tanpa AI (docs/14).
