# 20 — GUARDRAILS

Larangan keras operasional. Keamanan rinci: docs/21. Perubahan: docs/22.

1. JANGAN menambah menu, halaman, rute, atau tabel di luar Peta Rancangan v3 / `openapi.yaml` tanpa persetujuan pengguna (Mode Pembaruan).
2. JANGAN mengubah `../kontrak/openapi.yaml` dari sesi coding; perubahan kontrak = gerbang docs/27.
3. JANGAN memaparkan field akun/pribadi di `Publik\*Resource`, Blade, atau log; JANGAN mengirim `null` untuk field sensitif — hilangkan.
4. JANGAN menyimpan atau menimpa angka stok/terisi/porsi secara langsung; hanya lewat kejadian.
5. JANGAN memanggil Claude/WA/FCM di luar `App\Services` atau tanpa `Fake` di tes; JANGAN menaruh kunci di luar `.env`.
6. JANGAN membuat endpoint DELETE data induk atau `forceDelete` laporan.
7. JANGAN menonaktifkan validasi, Policy, throttle, verifikasi tanda tangan webhook, atau test `Kontrak`/`AntiBocor` untuk "sementara".
8. JANGAN menambah dependency Composer tanpa alasan tertulis di PR dan tanpa lewat docs/22.
9. JANGAN menjalankan migrasi destruktif, `db:seed` ke produksi, atau deploy pada H-3 s/d H+1 tanpa gerbang docs/22.
10. JANGAN menulis NIK, HP, isi pesan WA, atau `data_anak` ke log, pesan error, atau komentar kode.
