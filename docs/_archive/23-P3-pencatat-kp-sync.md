# 23 — Arsip kriteria P3 (diterima 2026-12-23, PR #20)

Dipindahkan dari `docs/23_ACCEPTANCE_CRITERIA.md` setelah slice P3 lulus gerbang;
penegaknya kini test suite frontend (`flutter test --name Parkir` dan `--name Sync`,
widget pencatat 9 tes, golden `GridPencatat` + halaman dua breakpoint, integrasi
Prism wiring 3 tes dan backend nyata 3 tes via job CI "Integrasi FE↔BE").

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