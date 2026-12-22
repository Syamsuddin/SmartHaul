# 24 — DEFINITION_OF_DONE

## Setiap task
- [ ] Kriteria docs/23 terpenuhi, atau tujuan task tertulis di PR dan tercapai.
- [ ] Tes baru untuk perilaku baru atau bug; seluruh tes sisi yang disentuh hijau di CI.
- [ ] Tidak ada menu, halaman, rute, atau tabel baru; kontrak tidak berubah di luar docs/27.
- [ ] Tidak melanggar docs/20 dan docs/21; penempatan sesuai docs/12.
- [ ] Dokumen pemilik + `docs/_MANIFEST.json` diperbarui bila fakta berubah; kedua validator hijau.

## Tambahan bila menyentuh backend
- [ ] `Kontrak` dan `AntiBocor` hijau; Pint dan PHPStan bersih.
- [ ] Proyeksi tetap dapat dihitung ulang dengan hasil sama.
- [ ] Migrasi reversibel atau melewati docs/22.

## Tambahan bila menyentuh frontend
- [ ] `flutter analyze` bersih; tes dan golden hijau; uji offline hijau bila menyentuh antrean.
- [ ] Empat state tampil; layak di 360 dp, dan 1280 dp untuk dasbor.
- [ ] Kejadian lewat SyncWorker; angka server dan tertunda terpisah; hanya token docs/26.

## Slice baru dianggap selesai ujung ke ujung bila
- [ ] Alur docs/06 yang bersangkutan berjalan dari layar nyata ke backend nyata, bukan hanya ke Prism.
