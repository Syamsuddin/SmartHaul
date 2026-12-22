# 23 — ACCEPTANCE_CRITERIA

Per fitur aktif; yang diterima diarsipkan ke `docs/_archive/23-{fitur}.md`. DoD: docs/24. Kriteria antarmuka mengikuti pola docs/26 (empat state, 360 dp, konfirmasi aksi destruktif, nilai hanya dari token) dan berlaku untuk semua halaman di bawah.

## F-17 Sinkronisasi (`Sync`)
- Given 25 kejadian dibuat offline, When konektivitas kembali, Then satu `POST /sync/push` berisi 25 item dengan `client_uuid` yang sama seperti saat dibuat; respons `diterima` mengubah status menjadi terkirim.
- Given kirim ulang batch yang sama, Then semua `duplikat`, tidak ada baris lokal baru, angka tertunda = 0.
- Given item `ditolak` 409, Then tampil di Status sinkronisasi dengan `message` kontrak dan tidak dikirim ulang otomatis.
- Given 401 saat offline, Then antrean utuh dan layar kerja tetap bisa menambah kejadian.
- **Verifikasi:** `flutter test --name Sync` + `integration_test/parkir_offline_test.dart`.

## F-03 Pencatat gerbang KP (`Parkir`)
- Given KP terpilih dan fase kedatangan, When ketuk R4 kolom merah, Then angka tertunda r4 +1 dalam ≤ 100 ms, haptic, tanpa permintaan jaringan; ketuk R2 → +5 (atau `R2_STEP`).
- Given angka server r4=50 dan tertunda +3, Then layar menampilkan "50" dan "+3 belum terkirim" sebagai dua elemen (golden).
- Given Undo ditekan dalam 5 detik, Then kejadian balik dibuat (arah keluar, jumlah sama), bukan penghapusan.
- Given dasbor web, Then halaman Pencatat gerbang tidak ada di navigasi.
- **Verifikasi:** `flutter test --name Parkir` + golden `GridPencatat`.

## F-01 Relawan (`Relawan`)
- Given peran petugas, When membuka detail relawan, Then bagian NIK/alamat tidak dirender (field absen) tanpa error.
- Given koordinator, When Verifikasi → aktif, Then dialog catatan → `POST /relawan/{id}/verifikasi` → badge status berubah; kartu: tombol hanya saat `aktif`, membuka PDF dan share sheet.
- Given relawan memindai QR sah, Then kejadian `checkin` masuk antrean dan Tugas saya menampilkan jam check-in setelah sinkron; QR asing → pesan "QR tidak dikenal".
- Given relawan login, Then bottom bar tepat 5 tujuan (Tugas saya, Check-in QR, Buat laporan, Pengumuman, Status sinkronisasi).
- **Verifikasi:** `flutter test --name Relawan`.

## F-06 Laporan (`Laporan`)
- Given offline, When Buat laporan dengan foto 4 MB, Then foto dikompres ≤ 800 px, tersimpan lokal, badge antrean +1; setelah online, Detail laporan menampilkan status `baru`.
- Given item laporan `ditolak` 422, Then Status sinkronisasi menawarkan "Buka & koreksi" yang membuka formulir terisi; kiriman koreksi memakai `client_uuid` baru.
- Given koordinator, When Tugaskan, Then daftar relawan aktif lingkupnya; sukses → status `ditugaskan`.
- **Verifikasi:** `flutter test --name Laporan`.

## F-02 F-04 F-07 F-09 Kejadian lain (`Logistik`, `Dapur`, `Kesehatan`, `Kebersihan`)
- Mutasi keluar melebihi stok tampil peringatan lokal (angka server − tertunda < 0) tetapi tetap dapat dikirim (server yang memutuskan); 422 → ditolak.
- Produksi dapur: dua kejadian (masak 500, salur 300) → kartu angka hari ini memperlihatkan tertunda sampai sinkron.
- Kunjungan: pemilih jam dibulatkan; kolom nama pasien tidak ada di formulir.
- Kebersihan: relawan mengubah kondisi lewat chip; kejadian masuk antrean.
- **Verifikasi:** `flutter test --name "Logistik|Dapur|Kesehatan|Kebersihan"`.

## F-16 Masuk & struktur (`Auth`, `Struktur`)
- Login web menampilkan captcha; mobile tidak. 429 → hitung mundur dari `coba_lagi_detik`.
- Setelah login, pull penuh dengan indikator progres bytes; menu sesuai peran dari `/me` (snapshot menu per peran = golden).
- Posko & subposko: peta editor memindahkan titik → `PATCH` dengan `geom [lng, lat]` (uji unit geo).
- Zona koordinasi dan Zona & stiker adalah dua halaman dengan label berbeda; tidak ada dropdown bernama "Zona" saja.
- **Verifikasi:** `flutter test --name "Auth|Struktur"`.

## F-05 Lalu lintas (`LaluLintas`)
- Susun rute: drag-and-drop ruas + arah per ruas, pratinjau polyline; 422 `rute_tidak_bersambung` menyorot ruas setelah `putus_setelah_urutan`.
- Jaringan J & P menampilkan P sebagai titik, J sebagai garis, kondisi terakhir sebagai warna semantik (token).
- **Verifikasi:** `flutter test --name LaluLintas`.

## F-11 F-18 Komando (`Komando`, `Pengumuman`)
- Dasbor menampilkan kartu angka dari `/dasbor` dengan `diperbarui_at`; peta operasi memuat lapisan yang dipilih; Rekap & laporan mengunduh xlsx lewat share sheet.
- Terbitkan pengumuman selalu lewat `DialogKonfirmasi` yang menyebut sasaran; koordinator tidak melihat opsi sasaran publik.
- **Verifikasi:** `flutter test --name "Komando|Pengumuman"`.

## F-12 F-13 F-14 AI (`Ai`)
- Kotak masuk WA: draf AI tampil sebagai formulir terisi yang dapat dikoreksi; "Jadikan laporan" → `POST /pesan-wa/{id}/jadikan-laporan`; 503 → `EmptyState` AI tidak tersedia.
- Ringkasan AI: `POST` → 202 → polling GET sampai `selesai`, batas 60 detik lalu pesan "masih diproses".
- Prediksi: 409 `data_historis_kurang` → `EmptyState` yang mengarahkan ke Periode haul & data historis.
- **Verifikasi:** `flutter test --name Ai`.
