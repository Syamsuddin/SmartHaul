# 00 — EXECUTIVE_SUMMARY

**Masalah.** Petugas haul bekerja di tengah jutaan orang dengan sinyal yang hampir pasti lumpuh, HP di satu tangan, dan waktu beberapa detik per pencatatan. Aplikasi yang bergantung pada internet, atau punya banyak menu, tidak akan dipakai di hari H. Koordinator dan admin Tim Induk butuh satu dasbor dan peta yang sama dari laptop.

**Solusi.** SmartHaul frontend: satu kode Flutter untuk Android, iOS (petugas, relawan, koordinator) dan web (dasbor koordinator/admin). Offline-first: basis data lokal (drift + SQLCipher), antrean kejadian ber-`client_uuid`, SyncWorker tunggal. Semua akses data lewat `api_client` hasil codegen dari `../kontrak/openapi.yaml` v0.1.0 — tidak ada nama field yang diketik tangan. Halaman publik jemaah bukan bagian paket ini (landing Blade di backend).

**Nilai / metrik sukses.** Layar pencatat gerbang KP, produksi dapur, mutasi logistik, kunjungan, buat laporan, check-in, dan tugas saya berfungsi penuh dalam mode pesawat dan tersinkron tanpa duplikasi; relawan melihat ≤ 5 menu; aplikasi terbuka ke layar kerja ≤ 3 detik di Android kelas menengah.

**Pengguna sasaran.** Admin Tim Induk (13 menu), koordinator zona/organisasi (7), petugas modul (3), relawan (5).

**Status & cakupan.** Greenfield. Peta Rancangan v3 = plafon: 32 menu, 41 submenu, 40 halaman (35 di paket ini; 5 halaman publik di backend). Fitur: docs/01. Batas: docs/02. Tampilan: docs/26.
