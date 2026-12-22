# 18 — REPAIR_RULES

1. Reproduksi dengan test merah dulu: unit untuk `SyncWorker`/Repository, widget untuk tampilan, integration untuk alur offline.
2. Akar masalah sebelum tambalan; gejala angka ganda hampir selalu `client_uuid` (docs/16), bukan server.
3. Perbaikan minimal dalam scope bug; perubahan token UI, skema drift, atau kontrak = task terpisah (docs/22, docs/27).
4. Jangan "memperbaiki" ketidaksesuaian payload di client dengan model tulisan tangan — regen `api_client`; bila kontrak yang salah, gerbang docs/27.
5. Jangan menonaktifkan golden/analyze/integration test; perbarui golden hanya bila token berubah lewat docs/22.
6. Setelah perbaikan: test regresi tetap ada, `flutter analyze` bersih, catat gejala → akar → perbaikan di PR.
