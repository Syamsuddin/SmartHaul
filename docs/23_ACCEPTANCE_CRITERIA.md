# 23 — ACCEPTANCE_CRITERIA

Fitur aktif, dikelompokkan menurut fase docs/03. Kriteria backend yang sudah diterima ada di `docs/_archive/23-*.md`; penegaknya kini test suite. DoD: docs/24. Kriteria halaman selalu termasuk pola docs/26.

## P1 — F-16 Struktur & akun (backend)
- Given admin, When membuat akun koordinator zona 1 lewat `POST /pengguna`, Then akun itu bisa login; `PATCH aktif=false` → token yang sedang dipakai langsung ditolak 401.
- Given koordinator zona 1, When `GET /posko?zona_koordinasi_id=<zona 6>`, Then daftar kosong; `PATCH /posko/{posko zona 6}` → 403 `di_luar_lingkup`.
- Given haul 23 aktif, When haul lain diaktifkan, Then 409; tetap satu yang aktif.
- Given `PATCH /haul/{id}` fase `kepulangan`, Then mutasi parkir berikutnya bercap `kepulangan`, dan perubahan tercatat di `log_audit`.
- Given server baru tanpa akun, Then ada satu cara terdokumentasi membuat admin pertama tanpa menaruh kata sandi di repo atau riwayat perintah.
- **Verifikasi:** `php artisan test --filter="Struktur|Pengguna|Haul|Lingkup"`; `validate_terpadu.py` melaporkan 97/97 rute.

## P1 — F-17, F-11 Penutupan selisih (backend)
- Given satu kejadian untuk **setiap** nilai enum `jenis` di kontrak, When `POST /sync/push`, Then semuanya `diterima`; kirim ulang → semuanya `duplikat`.
- Given peran yang ditolak endpoint langsung, When kejadian yang sama dikirim lewat sync, Then `ditolak` dengan `code` yang sama.
- Given `GET /peta`, Then lapisan dapur dan laporan aktif ada dan mematuhi lingkup.
- **Verifikasi:** `php artisan test --filter="Sync|Peta|Kontrak"`.

## P2 — F-16 Masuk & fondasi (frontend, `Auth`)
- Login web menampilkan captcha, HP tidak. 429 → hitung mundur dari `coba_lagi_detik`.
- Setelah login, pull penuh dengan progres; menu per peran sama dengan docs/05 (golden per peran).
- Basis data lokal tidak dapat dibuka tanpa kunci; aplikasi berhenti dengan pesan jelas bila sandi tidak aktif.
- **Verifikasi:** `flutter test --name Auth`.

## P3 — F-17 Sinkronisasi (frontend, `Sync`)
- Given 25 kejadian offline, When online, Then satu push berisi 25 item dengan `client_uuid` semula; semua menjadi terkirim.
- Given batch yang sama dikirim ulang, Then semua `duplikat`, angka tertunda 0, tidak ada baris lokal baru.
- Given aplikasi dimatikan paksa di tengah kirim, When dibuka lagi, Then tidak ada kejadian hilang atau ganda.
- Given satu item `ditolak`, Then tampil dengan `message` dan tidak dikirim ulang otomatis; item lain tetap terkirim.
- Given item `ditolak` ber-`code` `internal`, Then item tetap antre dan dikirim ulang dengan uuid yang sama.
- Given 401 saat offline, Then antrean utuh dan pencatatan tetap bisa.
- **Verifikasi:** `flutter test --name Sync` + uji offline terhadap Prism **dan** backend nyata.

## P3 — F-03 Pencatat gerbang KP (frontend, `Parkir`)
- Ketuk R4 merah → tertunda +1 dalam ≤ 100 ms, haptic, tanpa permintaan jaringan; ketuk R2 → +`R2_STEP`.
- Server 50 dan tertunda 3 → dua elemen, "50" dan "+3 belum terkirim".
- Undo ≤ 5 detik → kejadian balik berjumlah sama, bukan penghapusan.
- Fase aktif selalu tampil; bila belum ditetapkan, layar memperingatkan **sebelum** petugas mencatat.
- Halaman ini tidak ada di navigasi web.
- **Verifikasi:** `flutter test --name Parkir` + golden `GridPencatat`.

## P4 — F-01 Relawan, F-06 Laporan (frontend, `Relawan`, `Laporan`)
- Detail relawan tanpa field sensitif di respons → bagian itu tidak dirender, tanpa galat.
- Verifikasi → dialog catatan → badge berubah; tombol kartu hanya saat `aktif`, membuka PDF dan share sheet.
- QR sah → `checkin` masuk antrean, jam tampil setelah sinkron; QR asing → "QR tidak dikenal".
- Relawan melihat tepat lima tujuan bottom bar.
- Laporan offline berfoto 4 MB → foto ≤ 800 px, badge +1; setelah online statusnya `baru`.
- Laporan `ditolak` 422 → "Buka & koreksi" membuka formulir terisi; kiriman koreksi ber-uuid baru.
- Koordinator menugaskan → hanya relawan aktif lingkupnya → status `ditugaskan`.
- **Verifikasi:** `flutter test --name "Relawan|Laporan"`.

## P5 — F-02 F-04 F-05 F-07 F-09 Kejadian lain (frontend)
- Mutasi keluar melebihi stok → peringatan lokal, tetap bisa dikirim; server yang memutuskan.
- Masak 500 lalu salur 300 → dua kejadian; kartu hari ini menampilkan tertunda sampai sinkron.
- Kunjungan: jam dibulatkan; tidak ada isian nama pasien.
- Kondisi fasilitas dan jalur diubah lewat chip dan masuk antrean.
- **Verifikasi:** `flutter test --name "Logistik|Dapur|Kesehatan|Kebersihan|LaluLintas"`.

## P6 — F-05 F-11 F-16 Dasbor, peta, struktur (frontend)
- Dasbor menampilkan `diperbarui_at` dan fase aktif; peta memuat hanya lapisan yang dipilih; xlsx terunduh.
- Memindah titik posko → `PATCH` dengan `[lng, lat]` benar.
- Susun rute: seret ruas + arah, pratinjau garis; 422 menyorot ruas yang putus.
- Zona koordinasi dan Zona & stiker adalah dua halaman; tidak ada label "Zona" saja.
- **Verifikasi:** `flutter test --name "Komando|Struktur|LaluLintas"`.

## P7 — F-08 F-12 F-13 F-14 F-18 Komunikasi & AI (frontend)
- Terbitkan pengumuman selalu lewat dialog yang menyebut sasaran; koordinator tidak melihat pilihan publik.
- Draf AI tampil sebagai formulir yang bisa dikoreksi dan jelas berlabel draf; tidak ada laporan yang lahir tanpa ketukan petugas.
- Ringkasan: 202 → polling sampai `selesai`, batas 60 detik lalu "masih diproses". 503 → AI tidak tersedia.
- Prediksi 409 → mengarahkan ke Periode haul & data historis. Penginapan: ubah status tersedia/penuh.
- **Verifikasi:** `flutter test --name "Pengumuman|Ai|Penginapan"`.

## P8 — F-10 F-15 Siap produksi (backend)
- `k6 run tests/k6/snapshot.js` dari luar server → p95 < 100 ms, origin ≤ 4 hit dalam 2 menit.
- Laman Tanya SmartHaul ≤ 200 KB; AI mati → FAQ statis tetap terbaca.
- Push nyata sampai ke satu HP uji memakai kredensial OAuth yang diperbarui otomatis.
- Latihan deploy lalu rollback di staging ≤ 1 menit, tanpa kehilangan kejadian.
- **Verifikasi:** `php artisan test --filter="Landing|Chat|Pengumuman"` + catatan latihan.

## P9 — Uji lapangan
- Tiga titik, ≥ 10 petugas, ≥ 2 jam, dengan sinyal sengaja diputus: jumlah di server = jumlah hitung manual; 0 kejadian ganda; 0 hilang.
- Anak hilang simulasi ditugaskan ≤ 15 menit sejak masuk.
- **Lulus bila** kedua angka itu dicatat dan ditandatangani PIC; setelah itu kontrak dibekukan di 1.0.0.
