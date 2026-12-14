# 27 — API_CONTRACT (sisi backend)

Peran paket: **backend** (penyedia). Kontrak: `../kontrak/openapi.yaml` **v0.1.2** (pin: `_MANIFEST.json → split.contract_version`). Aturan payload, glosarium, kode error, auth: `../kontrak/KONTRAK.md`. Dokumen ini tidak memuat endpoint.

## Presedensi
Kontrak menang. Respons yang tidak lolos Spectator = bug backend, bukan alasan mengubah YAML. Selisih yang menurut backend perlu perubahan kontrak → berhenti, tulis diff, gerbang manusia.

## Alur perubahan kontrak
1. Diff `openapi.yaml` (bukan kode) + `x-asal`; `npx @redocly/cli@1 lint`.
2. Konfirmasi manusia → bump `info.version` (minor additive / major breaking) → PR kontrak merge.
3. Kedua manifest memperbarui `split.contract_version`; backend implementasi + `KontrakTest`; frontend regen.
4. `bash ../kontrak/scripts/validate-kontrak.sh` hijau.

## Perintah sisi backend
| Tujuan | Perintah |
|---|---|
| Uji kontrak | `php artisan test --filter=Kontrak` (Spectator, `SPECTATOR_SOURCE=../kontrak/openapi.yaml`) |
| Fuzzing opsional | `schemathesis run ../kontrak/openapi.yaml --base-url http://localhost:8000/api/v1 -H "Authorization: Bearer $TOKEN" --checks all` |
| Lint kontrak | `npx @redocly/cli@1 lint ../kontrak/openapi.yaml` |

## Larangan
- Menambah/mengubah path, method, field, atau enum langsung di kode tanpa lewat kontrak.
- Mengirim field di luar schema (Spectator menolak `additionalProperties` pada schema ketat) atau `null` untuk field sensitif yang seharusnya dihilangkan.
- Mengubah arti `code` error yang sudah ada di KONTRAK.md.
