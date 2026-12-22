# 16 — DEBUGGING_GUIDE

Log: docs/15 (stub: log lokal `debugPrint` + Status sinkronisasi). Perintah: docs/11.

## Gejala → langkah
| Gejala | Langkah |
|---|---|
| Angka KP di layar ≠ dasbor | Bandingkan angka server vs tertunda; buka Status sinkronisasi: item ditolak? `kode_error` apa |
| Kejadian terkirim dua kali di server | Cari `client_uuid` berbeda untuk ketukan yang sama → bug: uuid dibuat ulang saat retry |
| Antrean tidak pernah terkirim | Konektivitas terdeteksi? SyncWorker hidup (provider keepAlive)? token 401? lihat `percobaan` & backoff |
| Titik peta meleset ke laut | lng/lat tertukar; pastikan lewat `geo.dart` |
| Layar relawan crash | Field sensitif tidak ada di JSON; model harus nullable |
| Dasbor web kosong | Web tidak punya drift; pastikan halaman memakai jalur online-only |
| Warna/ukuran "beda sendiri" | Nilai di luar `tokens.dart`; golden akan merah |
| Prism menolak request | Body tidak sesuai schema kontrak; jangan "memperbaiki" di client, regen dari kontrak |

## ⚠️ Jebakan proyek (landmines)
- **Dua makna "zona"**: zona koordinasi (posko, lingkup koordinator) vs zona stiker (KP, rute). Dua model, dua label; jangan satu dropdown "Zona".
- **GeoJSON `[lng, lat]`** dari API; flutter_map `LatLng(lat, lng)`. Konversi hanya di `core/map/geo.dart`.
- **`client_uuid` dibuat sebelum baris disimpan** dan tidak pernah diganti saat kirim ulang; koreksi laporan yang ditolak = kiriman baru dengan uuid baru, kejadian lama tetap `ditolak`.
- **Angka tertunda ≠ angka server**: tampilkan terpisah; jangan menjumlahkan diam-diam.
- **Field sensitif bisa absen (bukan null)**: model nullable, UI kondisional.
- **Flutter Web tanpa drift/SQLCipher**: layar pencatat offline disembunyikan di web; jangan mencoba polyfill.
- **401 saat offline**: jangan hapus antrean; minta login saat online.
- **Kotak masuk WA, Ringkasan AI, Prediksi online-only**: state "butuh sinyal", batas 10 detik.
- **Undo** membuat kejadian balik, bukan menghapus; setelah terkirim pun masih bisa di-undo (kejadian balik baru).
- **Haul aktif** dari `/me`/pull; semua query data acuan difilter `haul_id`; jangan cache lintas haul.
