# 20 — GUARDRAILS

Larangan keras operasional. Keamanan: docs/21. Perubahan: docs/22.

1. JANGAN menambah menu, halaman, atau aksi di luar Peta Rancangan v3 / docs/26 tanpa persetujuan pengguna (Mode Pembaruan).
2. JANGAN mengetik path, nama field, atau enum API; hanya `packages/api_client` dari kontrak terpin (docs/27).
3. JANGAN menghitung stok/terisi/porsi sebagai kebenaran di klien; tampilkan angka server + tertunda berlabel.
4. JANGAN memakai nilai warna/ukuran/font di luar `tokens.dart` (docs/26); kata sifat estetika bukan spesifikasi.
5. JANGAN menghapus baris `antrean_kejadian` karena error jaringan/401; hanya status yang berubah.
6. JANGAN menyimpan token di SharedPreferences atau foto KTP di cache/galeri.
7. JANGAN membuat pengirim HTTP kedua untuk kejadian; semua lewat `SyncWorker`.
8. JANGAN menambah paket pub tanpa alasan tertulis dan docs/22; JANGAN menambah paket UI komponen.
9. JANGAN merender aksi terbitkan/nonaktifkan/batalkan tanpa `DialogKonfirmasi`.
10. JANGAN mengubah skema drift tanpa migrasi teruji; data lokal petugas tidak boleh hilang saat pembaruan aplikasi.
