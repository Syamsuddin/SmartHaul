# 24 — DEFINITION_OF_DONE

Berlaku untuk setiap task backend:
- [ ] Kriteria terima fitur di docs/23 terpenuhi (atau task bukan fitur: tujuan task tercapai & tertulis di PR).
- [ ] `php artisan test` hijau, termasuk `Kontrak` dan `AntiBocor`; test baru untuk perilaku baru/bug.
- [ ] `vendor/bin/pint --test` dan `phpstan` bersih.
- [ ] Tidak ada regresi pada alur docs/06; proyeksi tetap dapat dihitung ulang (`proyeksi:hitung-ulang`).
- [ ] Sesuai struktur docs/12 (logika di Action, Resource per peran, layanan luar di Services).
- [ ] Tidak melanggar docs/20/21; tidak mengubah `openapi.yaml` di luar gerbang docs/27; migrasi reversibel atau bergerbang docs/22.
- [ ] Dokumen pemilik + `_MANIFEST.json` diperbarui bila fakta berubah; `bash scripts/validate.sh` hijau.
