# 25 — RELEASE_CHECKLIST

Berurutan; tiap langkah punya sinyal lulus. Gerbang: docs/22. Perintah: docs/11.

| # | Langkah | Lulus bila |
|---|---|---|
| 1 | CI pada tag rilis: `php artisan test`, `Kontrak`, `AntiBocor`, pint, phpstan; `validate-kontrak.sh` dari root | semua hijau; `split.contract_version` kedua paket = `info.version` |
| 2 | Staging: deploy tag, `migrate --force` pada salinan data produksi terbaru | migrasi selesai tanpa error; `proyeksi:hitung-ulang semua` = angka sebelum |
| 3 | Smoke staging | `/publik/snapshot` 638 titik; login tiap peran; `/sync/push` contoh 10 item `diterima`; kartu PDF terbuka |
| 4 | Backup produksi (`pg_dump` + arsip disk privat) | restore uji di staging berhasil |
| 5 | Jendela deploy (bukan H-3…H+1): `deploy/deploy.sh <tag>` — maintenance ≤ 5 menit, Horizon dihentikan lalu dijalankan ulang | symlink pindah; `php artisan about` menunjukkan tag |
| 6 | `migrate --force` produksi (hanya bila ada) | selesai; rollback plan di tangan |
| 7 | Smoke produksi | `/up` 200; snapshot umur < 60 detik; login admin; 1 mutasi uji di KP demo lalu dibatalkan dengan mutasi balik |
| 8 | Pantau 30 menit | Horizon tanpa failed job baru; p95 `/sync/push` < 3 detik; alarm snapshot tidak berbunyi |
| 9 | Catat rilis | tag, migrasi, perubahan kontrak, PIC yang menyetujui |

**Rollback:** symlink ke release sebelumnya (≤ 1 menit); bila migrasi destruktif telah jalan → restore backup langkah 4 (downtime ≤ 15 menit) dan umumkan ke koordinator lewat pengumuman internal.
