# 01 — PRD

Pemilik fitur & user story. Kriteria terima: docs/23. Halaman: docs/26. Tabel: docs/07. Endpoint: `kontrak/openapi.yaml` (`x-asal`). Peta silang fitur → halaman → endpoint → tabel dihasilkan mesin di `docs/_KETERLACAKAN.md`.

## Fitur (semua MVP, satu rilis; urutan pengerjaan di docs/03)
| ID | Fitur | Sisi backend | Sisi frontend | Offline |
|---|---|---|---|---|
| F-16 | Struktur & akun | haul, zona koordinasi, posko, subposko, organisasi mitra, pengguna, wilayah, log audit; impor data Tim Induk | Masuk; Zona koordinasi; Posko & subposko (peta editor); Organisasi mitra; Pengguna; Master wilayah; Periode haul & data historis | cache baca |
| F-17 | Sinkronisasi | push idempoten per `client_uuid` (≤ 500 item), pull delta per lingkup | antrean lokal, SyncWorker, Status sinkronisasi | inti |
| F-01 | Relawan | registrasi (NIK terenkripsi), verifikasi, penugasan, check-in, kartu PDF, impor CSV | Daftar & verifikasi; Shift & penugasan; Kartu; Check-in QR; Tugas saya | ya |
| F-02 | Logistik | barang, ambang, mutasi, stok turunan, notifikasi ambang | Stok barang; Mutasi logistik | mutasi ya |
| F-03 | Kantong parkir | kapasitas Bus/R4/R2, mutasi per stiker terlihat, terisi turunan, rekap | Kantong parkir; Pencatat gerbang KP; Rekap kendaraan | pencatat ya |
| F-04 | Dapur | dapur, produksi & penyaluran per kejadian | Dapur umum; Produksi & penyaluran | produksi ya |
| F-05 | Lalu lintas | zona stiker, persimpangan, jalur, rute resmi bersambung, kondisi jalur | Jaringan J & P; Rute resmi; Susun rute; Zona & stiker | cache baca, kondisi ya |
| F-06 | Pusat laporan | siklus status, penugasan, SLA, retensi data anak | Daftar; Detail; Buat laporan | ya |
| F-07 | Kesehatan | posko, nakes, ambulans, kunjungan agregat per jam | Posko kesehatan; Catat kunjungan | kunjungan ya |
| F-08 | Penginapan | lokasi, kapasitas, status | Penginapan | cache |
| F-09 | Kebersihan | toilet/air wudhu/TPS + riwayat kondisi | Fasilitas kebersihan | kondisi ya |
| F-10 | Info publik | snapshot ber-cache + landing dan peta Blade | — (bukan Flutter) | — |
| F-11 | Komando | dasbor, peta GeoJSON internal, rekap json/xlsx | Dasbor komando; Peta operasi; Rekap & laporan | cache |
| F-12 | AI laporan WA | webhook Meta, antrean, draf terstruktur | Kotak masuk WA (verifikasi draf) | online |
| F-13 | Ringkasan AI | ringkasan & rekomendasi per lingkup, batas biaya | Ringkasan AI | online |
| F-14 | Prediksi | statistik dari data historis; AI hanya menjelaskan | Prediksi kebutuhan | online |
| F-15 | Chatbot jemaah | chat publik dari snapshot + FAQ, dibatasi laju; laman Blade | — (bukan Flutter) | — |
| F-18 | Pengumuman | draf → terbit, push per sasaran | Pengumuman + notifikasi | cache |

## User story inti
- Sebagai **petugas gerbang KP**, saya ingin mencatat Bus/R4/R2 per stiker dengan satu ketukan tanpa menunggu jaringan, agar hitungan tidak hilang saat arus deras dan tidak ganda setelah sinkron.
- Sebagai **relawan**, saya ingin langsung melihat tugas saya dan tombol check-in, tanpa menu lain.
- Sebagai **koordinator zona**, saya ingin memverifikasi relawan dari HP dan mencetak kartunya, agar relawan dikenali di lapangan.
- Sebagai **petugas laporan**, saya ingin pesan WA menjadi draf yang tinggal diverifikasi, agar anak hilang ditugaskan ≤ 15 menit.
- Sebagai **admin Tim Induk**, saya ingin memuat rute resmi Polres/Dishub beserta nomor suratnya dan menetapkan fase aktif, agar semua orang memegang arahan yang sama.
- Sebagai **petugas apa pun**, saya ingin tahu berapa catatan yang belum terkirim dan mengapa ada yang ditolak.
- Sebagai **jemaah**, saya ingin memilih warna stiker lalu melihat rute dan KP yang tersedia, tanpa akun.
- Sebagai **admin**, saya ingin angka tiap haul tersimpan, agar haul berikutnya direncanakan dari data.

## Non-fungsional
| Sisi | Sasaran |
|---|---|
| Publik | Snapshot 2.000 permintaan/detik di Nginx/CDN, origin ≤ 2 permintaan/menit; laman Blade ≤ 200 KB |
| Backend | Push 500 item ≤ 3 detik; p95 API ber-token ≤ 400 ms; semua modul berjalan tanpa AI |
| Frontend | Dingin → layar kerja ≤ 3 detik; APK ≤ 40 MB; Android 8 / RAM 3 GB; target sentuh ≥ 48 dp |
| Privasi | UU PDP 27/2022, aturan di docs/21 |
