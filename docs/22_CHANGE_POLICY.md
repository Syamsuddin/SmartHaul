# 22 — CHANGE_POLICY

Friksi sebanding irreversibilitas. Rilis: docs/25. Perubahan kontrak: docs/27.

## Git & CI
- Satu slice = satu cabang `slice/<kode>-<nama>` dari `main` = satu PR draft. Dilarang commit langsung ke `main`.
- PR kontrak berdiri sendiri dan digabung **sebelum** PR implementasi kedua sisi.
- Workflow hanya di `.github/workflows/` pada akar repo, memakai `working-directory`; pemicu `main`, tag `v*`, dan `pull_request`.
- PR ditandai siap ditinjau hanya bila CI di GitHub hijau; hasil lokal tidak dihitung.
- **Penggabungan ke `main` = gerbang manusia.**
- Job `flutter` (analyze, test, golden) ditambahkan ke CI pada PR pertama P2.

## Operasi irreversibel → gerbang manusia, dicatat di PR
| Operasi | Gerbang |
|---|---|
| Migrasi destruktif PostgreSQL | Rencana rollback + uji di staging dengan salinan data + persetujuan PIC Tim Induk |
| Menghapus data produksi, termasuk seed ulang | Backup terverifikasi + persetujuan PIC |
| Migrasi skema drift | Uji pembaruan dengan antrean belum terkirim; `antrean_kejadian` tidak pernah dibuang |
| Kontrak breaking | Persetujuan pengguna; jadwal regen kedua sisi; aplikasi lama di lapangan ikut dihitung |
| Mengubah `NIK_PEPPER`, `APP_KEY`, kunci DB lokal | Migrasi terencana; tidak pada pekan haul |
| Menerbitkan pengumuman publik | Dialog konfirmasi, admin saja |
| Deploy atau rilis store H-3 s/d H+1 | Hanya hotfix keamanan/ketersediaan; persetujuan PIC + 2 pengembang |
| Mematikan retensi data anak | Dilarang; penundaan hanya atas permintaan tertulis Tim Induk |
| Penggabungan ke `main` | Persetujuan pengguna |

## Perubahan bergerbang ringan (persetujuan di PR)
Token UI (disertai golden baru) · dependensi baru (alasan, lisensi, alternatif bawaan) · batas throttle · `R2_STEP` bawaan (memengaruhi angka lapangan).

## Rollback
| Sisi | Cara |
|---|---|
| Backend | Pindahkan symlink ke rilis sebelumnya (≤ 1 menit); migrasi: `down()` teruji atau pulihkan backup. Snapshot terakhir tetap dilayani cache |
| Web dasbor | Kembalikan build sebelumnya |
| Aplikasi store | Hentikan rilis bertahap; aplikasi terpasang tidak bisa ditarik, jadi backend wajib tetap menerima klien versi kontrak minor sebelumnya |
