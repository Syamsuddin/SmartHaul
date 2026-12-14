# 02 — SCOPE

## In-scope (MVP)
- 35 halaman docs/26 untuk 4 peran ber-login; navigasi per peran; empat state di tiap halaman ber-data.
- Offline-first untuk layar kejadian (pencatat KP, produksi, mutasi logistik, kunjungan, kondisi, laporan, check-in) dan cache baca untuk data acuan.
- Konsumsi 97 operasi kontrak lewat `api_client` codegen; Prism mock untuk pengembangan tanpa backend.
- Pemindai QR check-in; peta flutter_map + OSM; notifikasi FCM; tampilan/berbagi kartu PDF dari backend.

## Out-of-scope (eksplisit)
- Halaman publik jemaah: landing, peta publik, chatbot (F-10, F-15) — milik backend (Blade ringan).
- Otorisasi: FE hanya menyembunyikan menu/aksi; penegakan di backend.
- Menghitung stok/terisi/porsi di klien sebagai kebenaran; FE menampilkan angka server + antrean lokal berlabel.
- Memanggil Claude/WhatsApp/FCM admin API dari aplikasi.
- Peta offline penuh (tile dipaketkan); hanya cache tile terbatas.
- Render PDF kartu di klien (dilakukan backend).
- Mode gelap kustom, tema per organisasi, multi-bahasa.

## Asumsi & batasan
- Dasbor web online-only (drift/SQLCipher tidak di web); layar pencatat offline disembunyikan di web.
- Perangkat minimal Android 8, RAM 3 GB; iOS 15.
- Sinkron tiap 2 menit saat ada sinyal dan segera saat konektivitas kembali [ASUMSI].
- Format kartu identitas resmi [ISI:]; ikon & nama paket [TERBUKA].
