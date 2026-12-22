# 24 — DEFINITION_OF_DONE

Berlaku untuk setiap task frontend:
- [ ] Kriteria docs/23 terpenuhi; halaman ber-data menampilkan empat state; layak di 360 dp dan (bila dasbor) 1280 dp.
- [ ] `flutter analyze` bersih; `flutter test` hijau termasuk golden; integration test offline hijau bila menyentuh antrean/sync.
- [ ] Tidak ada nilai UI di luar `tokens.dart`; tidak ada field/path API yang diketik tangan (`api_client` saja).
- [ ] Kejadian baru lewat `antrean_kejadian` + `SyncWorker`; angka server dan tertunda terpisah.
- [ ] Sesuai struktur docs/12; tidak melanggar docs/20/21; paket baru hanya lewat docs/22.
- [ ] Dokumen pemilik + `_MANIFEST.json` diperbarui bila fakta berubah; `bash scripts/validate.sh` hijau.
