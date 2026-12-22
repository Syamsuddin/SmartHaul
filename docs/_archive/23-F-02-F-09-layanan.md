# Arsip kriteria terima — F-02, F-04, F-07, F-08, F-09 Layanan

Diterima pada slice **B5a Layanan & logistik** (2026-12-14); klausa terakhirnya (`dasbor.kesehatan.kunjungan_hari_ini` bertambah) baru terpenuhi pada **B5b Komando**, setelah `/dasbor` ada.

Dibuktikan oleh `LogistikTest`, `DapurTest`, `KesehatanTest`, `PenginapanTest`, `KebersihanTest`, dan `DasborTest`.

---

## F-02 F-04 F-07 F-08 F-09 Layanan (`LogistikTest`, `DapurTest`, `KesehatanTest`, `PenginapanTest`, `KebersihanTest`)
- Logistik: stok 10, ambang 5, keluar 6 → `stok=4`, `di_bawah_ambang=true`, `KirimPush` dipanggil sekali; keluar 6 lagi (stok 4) → 422.
- Dapur: produksi masak 500 salur 300 (2 kejadian) → `porsi_masak_hari_ini=500`, `porsi_salur_hari_ini=300`.
- Kesehatan: kunjungan jam 10:17 → tersimpan `jam=10:00`; `dasbor.kesehatan.kunjungan_hari_ini` bertambah.
- Penginapan `PATCH status=penuh` → snapshot menampilkan `penuh`; kebersihan `PATCH kondisi` oleh relawan → `diperbarui_oleh` terisi, `kondisi_fasilitas` bertambah 1.
- **Verifikasi:** `php artisan test --filter="Logistik|Dapur|Kesehatan|Penginapan|Kebersihan"`.
- <!-- B5a (2026-12-14): seluruh butir blok ini sudah diterima KECUALI satu klausa pada butir kesehatan, yaitu `dasbor.kesehatan.kunjungan_hari_ini` bertambah — endpoint `/dasbor` baru dikerjakan pada B5b. Penggantinya untuk sementara: `GET /posko-kesehatan` memulangkan `kunjungan_hari_ini` dan `dirujuk_hari_ini` yang terbukti bertambah (KesehatanTest). Blok ini diarsipkan setelah B5b. -->

