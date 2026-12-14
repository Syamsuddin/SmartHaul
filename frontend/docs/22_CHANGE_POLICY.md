# 22 — CHANGE_POLICY

Friksi sebanding irreversibilitas. Rilis: docs/25.

## Git
Branch `claude/<fitur>` dari `main`; PR dengan CI hijau (`analyze`, `test`, golden) + review 1 orang; dilarang commit langsung ke `main`; PR yang mengubah `packages/api_client` harus merujuk PR kontrak yang sudah merge dan bump `split.contract_version`.

## Operasi irreversibel → gerbang manusia
| Operasi | Gerbang |
|---|---|
| Migrasi skema drift | Jalur migrasi `MigrationStrategy` teruji dengan DB berisi antrean belum terkirim; tidak boleh menghapus `antrean_kejadian` |
| Mengubah token UI (docs/26) | Persetujuan pengguna + pembaruan golden dalam PR yang sama |
| Menambah paket pub / paket UI | Alasan tertulis; alternatif bawaan Flutter sudah dipertimbangkan |
| Mengubah key secure storage / skema enkripsi DB | Migrasi data terencana; tidak pada pekan haul |
| Rilis store pada pekan haul (H-3…H+1) | Hanya hotfix crash/keamanan; persetujuan PIC Tim Induk; rilis bertahap 10% |
| Mengubah langkah `R2_STEP` default | Keputusan Tim Induk; mempengaruhi angka lapangan |

## Rollback
Rilis bertahap di Play Console / TestFlight; versi lama tetap kompatibel dengan kontrak minor yang sama; bila migrasi drift gagal di lapangan, aplikasi harus tetap bisa mengirim antrean lama (uji wajib sebelum rilis).
