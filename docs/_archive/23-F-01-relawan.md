# Arsip kriteria terima — F-01 Relawan

Diterima pada slice **B3 Laporan & relawan** (2026-12-14). Dipindah dari `docs/23_ACCEPTANCE_CRITERIA.md`
sesuai aturan emas #6 INDEX agar rute *Fitur baru* tetap murah pada slice berikutnya.

Dibuktikan oleh `tests/Feature/RelawanTest.php` (16 tes) dan `tests/Feature/AntiBocorTest.php`.

---

## F-01 Relawan (`RelawanTest`)
- Given NIK 16 digit valid, When `POST /relawan`, Then kolom `nik` bytea ≠ plaintext, `nik_hash` unik; NIK sama kedua kali → 422 `validasi.nik`.
- Given relawan `calon`, When `GET /relawan/{id}/kartu` → 409; When diverifikasi `aktif` lalu kartu → 200 PDF berisi QR `qr_token`; When `POST /checkin` dengan QR itu + penugasan aktif → `checkin_at` terisi; kedua kali `client_uuid` sama → `duplikat`.
- Given peran relawan membuka dirinya sendiri, When `GET /relawan`, Then JSON tanpa kunci `nik`, `alamat`, `tanggal_lahir`, `golongan_darah` (bukan null); peran petugas → 403.
  <!-- Dikoreksi 2026-12-14 (B3): kriteria semula memakai peran petugas, padahal matriks docs/05 memberi petugas ✗ atas data relawan, bukan baca-saja. Yang diuji tetap sama — field pribadi DIHILANGKAN, bukan null — hanya perannya diganti ke yang memang boleh membaca tanpa berhak atas data pribadi. -->
- Given koordinator zona A membuka dokumen relawan zona A, Then 200 + `log_audit(lihat_dokumen)`; zona B → 403.
- **Verifikasi:** `php artisan test --filter=Relawan`.

