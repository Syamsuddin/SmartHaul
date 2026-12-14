# 18 — REPAIR_RULES

1. **Reproduksi dulu** dengan feature test yang merah (nama `tests/Feature/<Fitur>Test::test_bug_<ringkas>`), bukan dengan menebak.
2. **Akar masalah** sebelum tambalan: bila gejalanya angka proyeksi, periksa kejadian (docs/16) — jangan "membetulkan" cache secara manual di produksi.
3. **Perbaikan minimal** dalam scope bug; refactor luas, perubahan skema, atau perubahan kontrak = task terpisah lewat docs/22/27.
4. **Jangan melonggarkan** validasi, Policy, uji kontrak, atau AntiBocor untuk membuat tes hijau.
5. Bug pada data impor (`../data/`) diperbaiki di seeder + ditandai `[VERIFIKASI]`, bukan dengan mengedit CSV sumber.
6. Setelah perbaikan: tes regresi tetap ada, `Kontrak` & `AntiBocor` hijau, catat di PR gejala → akar → perbaikan.
