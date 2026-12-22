# 22 — CHANGE_POLICY

Friksi sebanding irreversibilitas. Rilis: docs/25.

## Git
Branch `claude/<fitur>` dari `main`; PR wajib review 1 orang + CI hijau (`test`, `Kontrak`, `AntiBocor`, pint, phpstan); dilarang commit langsung ke `main`; perubahan kontrak di PR tersendiri **sebelum** PR implementasi (docs/27).

## Operasi irreversibel → gerbang manusia (konfirmasi eksplisit, dicatat di PR)
| Operasi | Gerbang |
|---|---|
| Migrasi destruktif (drop/rename kolom/tabel, ubah tipe geometri) | Rencana rollback + uji di staging dengan salinan data + persetujuan PIC Tim Induk |
| Menghapus data apa pun di produksi (termasuk `db:seed` ulang) | Backup terverifikasi + persetujuan PIC |
| Menerbitkan pengumuman `publik` / broadcast FCM | Dialog konfirmasi di aplikasi (field `konfirmasi`) — admin saja |
| Perubahan kontrak **breaking** (major) | Diff `openapi.yaml` disetujui kedua paket, jadwal regen |
| Mengubah `NIK_PEPPER`, `APP_KEY`, atau skema enkripsi | Migrasi ulang terencana; tidak pernah pada pekan haul |
| Deploy produksi H-3 s/d H+1 | Hanya hotfix keamanan/ketersediaan, persetujuan PIC + 2 pengembang |
| Mematikan job `HapusDataAnak` | Dilarang; hanya penundaan berdasar permintaan tertulis Tim Induk |

## Rollback
Deploy memakai release direktori + symlink (`deploy/deploy.sh`); rollback = pindah symlink ke tag sebelumnya ≤ 1 menit. Migrasi bergerbang menyertakan `down()` teruji atau restore backup. Snapshot publik terakhir tetap dilayani dari cache selama rollback.
