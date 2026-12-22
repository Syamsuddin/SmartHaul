# 20 — GUARDRAILS

Larangan keras. Keamanan rinci: docs/21. Jalan resmi untuk pengecualian: docs/22.

## Bersama
1. JANGAN menambah menu, halaman, rute, atau tabel di luar Peta Rancangan v3 (docs/02) tanpa persetujuan pengguna.
2. JANGAN mengubah `kontrak/openapi.yaml` dari sesi coding fitur; gerbang docs/27.
3. JANGAN mengubah backend dan frontend untuk "saling menyesuaikan" di luar kontrak dalam satu PR.
4. JANGAN menyimpan, menimpa, atau menghitung stok/terisi/porsi sebagai kebenaran; hanya proyeksi server dari kejadian.
5. JANGAN menulis NIK, HP, isi WA, atau `data_anak` ke log, pesan error, atau komentar kode.
6. JANGAN menambah dependensi tanpa alasan tertulis (docs/22).

## Backend
7. JANGAN memaparkan field akun/pribadi di Resource publik, Blade, atau konteks chat; JANGAN mengirim `null` untuk field sensitif.
8. JANGAN memanggil Claude/WA/FCM/reCAPTCHA di luar `App\Services`, atau memanggil layanan nyata dari tes.
9. JANGAN membuat endpoint DELETE data induk atau `forceDelete` laporan.
10. JANGAN menonaktifkan validasi, Policy, throttle, atau verifikasi tanda tangan webhook "sementara".
11. JANGAN menjalankan migrasi destruktif atau `db:seed` di produksi, atau deploy H-3 s/d H+1, tanpa gerbang docs/22.

## Frontend
12. JANGAN mengetik path, field, atau enum API; hanya `packages/api_client`.
13. JANGAN membuat pengirim kedua untuk kejadian; JANGAN menghapus `antrean_kejadian` karena error.
14. JANGAN memakai nilai rupa di luar `tokens.dart` (docs/26).
15. JANGAN menyimpan token di SharedPreferences atau foto KTP di cache/galeri.
16. JANGAN merender aksi terbitkan/nonaktifkan/batalkan tanpa `DialogKonfirmasi`.
17. JANGAN mengubah skema drift tanpa migrasi teruji dengan antrean yang belum terkirim.
