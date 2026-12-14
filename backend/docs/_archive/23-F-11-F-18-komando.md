# Arsip kriteria terima — F-11, F-18 Komando

Diterima pada slice **B5b Komando** (2026-12-14). Dibuktikan oleh `tests/Feature/DasborTest.php` (8 tes) dan `tests/Feature/PengumumanTest.php` (11 tes), ditambah dua tes kontrak.

---

## F-11 F-18 Komando (`DasborTest`, `PengumumanTest`)
- `GET /dasbor` koordinator zona A hanya menghitung laporan/relawan zona A; `median_menit_ke_tugas` dihitung dari `ditugaskan_at − dibuat_at`.
- `GET /laporan/rekap?format=xlsx` → file `.xlsx` dengan sheet per kelompok; `kelompok=zona_koordinasi` → 10 baris.
- Koordinator menerbitkan sasaran `publik` → 403; admin tanpa `konfirmasi=true` → 422; dengan → `terbit`, `KirimPush` topik `publik`, muncul di snapshot ≤ 60 detik.
- **Verifikasi:** `php artisan test --filter="Dasbor|Pengumuman"`.

