# 18 — REPAIR_RULES

1. **Tentukan sisi yang salah dulu**, dengan kontrak sebagai hakim: respons backend melanggar kontrak = bug backend; klien berasumsi di luar kontrak = bug frontend; kontraknya yang salah = berhenti, docs/27.
2. **Reproduksi dengan tes merah**: backend `tests/Feature/<Fitur>Test`; frontend unit (SyncWorker/Repository), widget (tampilan), atau integrasi (offline).
3. **Akar sebelum tambalan.** Angka proyeksi salah → periksa kejadian, jangan betulkan cache. Angka ganda → hampir selalu `client_uuid` (docs/16).
4. **Perbaikan minimal.** Refactor luas, skema DB, skema drift, token UI, dan kontrak = task terpisah lewat docs/22.
5. **Jangan melonggarkan** validasi, Policy, throttle, `Kontrak`, `AntiBocor`, golden, atau analyzer agar hijau.
6. **Ketidaksesuaian payload** tidak ditambal dengan model Dart tulisan tangan; perbaiki sisi yang salah lalu regen.
7. **Data impor** diperbaiki di seeder dengan tanda `[VERIFIKASI]`, bukan dengan menyunting `data/`.
8. Setelah selesai: tes regresi tetap ada; gejala → akar → perbaikan ditulis di PR; jebakan baru ditambahkan ke docs/16.
