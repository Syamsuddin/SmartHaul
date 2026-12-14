# 27 — API_CONTRACT (sisi frontend)

Peran paket: **frontend** (konsumen). Kontrak: `../kontrak/openapi.yaml` **v0.1.2** (pin: `_MANIFEST.json → split.contract_version`). Aturan payload, glosarium, kode error, auth: `../kontrak/KONTRAK.md`. Dokumen ini tidak memuat endpoint.

## Presedensi
Kontrak menang. Payload yang "tidak enak" dipakai di client bukan alasan model tulisan tangan; usulkan diff kontrak lewat gerbang manusia. Mock Prism = wujud kontrak saat backend belum ada; bila backend nyata berbeda dari Prism, itu bug backend — laporkan, jangan menyesuaikan client.

## Alur perubahan kontrak
1. Diff `openapi.yaml` + alasan dari sisi UI.
2. Konfirmasi manusia → bump versi → PR kontrak merge.
3. Regen `packages/api_client`, perbarui `split.contract_version`, sesuaikan Repository; backend menyesuaikan di sisinya.
4. `bash ../kontrak/scripts/validate-kontrak.sh` hijau.

## Perintah sisi frontend
| Tujuan | Perintah |
|---|---|
| Regen client | `../kontrak/KONTRAK.md` § Perintah → Codegen FE (dart-dio, json_serializable) |
| Mock | `npx @stoplight/prism-cli@5 mock ../kontrak/openapi.yaml -p 4010` |
| Uji decode model | `flutter test --name Kontrak` (decode contoh respons Prism untuk 97 operasi) |

## Larangan
- Mengetik nama field/path/enum; mengedit isi `packages/api_client` dengan tangan.
- Mengandalkan field sensitif selalu ada (kontrak: dihilangkan per peran).
- Menambah parameter query/cache-busting yang tidak ada di kontrak (snapshot publik bukan urusan paket ini).
