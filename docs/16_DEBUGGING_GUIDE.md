# 16 — DEBUGGING_GUIDE

Log: docs/15. Perintah: docs/11.

## Gejala → langkah
| Gejala | Periksa |
|---|---|
| Angka KP di layar ≠ dasbor | Angka tertunda di HP; item ditolak di Status sinkronisasi; lalu `proyeksi:hitung-ulang kp` |
| Kejadian ganda di server | `client_uuid` berbeda untuk ketukan yang sama = uuid dibuat ulang saat retry (bug frontend) |
| Semua mutasi parkir ditolak | `haul.fase_aktif` belum ditetapkan atau belum dipindah (docs/03 G-01) |
| `kunjungan` atau `kondisi_fasilitas` ditolak sync | docs/03 G-03, G-04 |
| Antrean tidak terkirim | Konektivitas; SyncWorker hidup; token 401; `percobaan` dan backoff |
| Snapshot basi | Penjadwal dan pekerja antrean hidup; Redis; jalankan `publik:snapshot` |
| Rute ditolak padahal benar | Arah `berlawanan` membalik P awal/akhir; lihat `putus_setelah_urutan` |
| Webhook WA tidak masuk | Token verifikasi (GET), app secret (tanda tangan), log 403 |
| Draf AI tidak muncul | Batas harian di `pemakaian_ai`; job gagal; `AI_NYATA` |
| Data yang seharusnya terlihat tidak ada | Zona/organisasi pengguna; scope `dalamLingkup` |
| Titik peta di laut | lng/lat tertukar |
| Dasbor web kosong | Web tidak punya drift; halaman harus memakai jalur online-only |
| Prism menolak permintaan | Body tidak sesuai kontrak; regen klien, jangan akali |

## ⚠️ Jebakan bersama
- **Dua makna "zona"**: koordinasi (radio, posko, lingkup) dan stiker (KP, rute). Tidak ada kolom `zona_id` atau dropdown "Zona" tanpa awalan.
- **`client_uuid`** dibuat klien sebelum baris disimpan dan tidak pernah diganti. Koreksi laporan = uuid baru.
- **Stok, terisi, porsi = proyeksi.** Bila berbeda dari kejadian, kejadian menang.
- **GeoJSON `[lng, lat]`**; CSV mHaul `latitude,longitude`; flutter_map `LatLng(lat, lng)`.
- **Field sensitif absen, bukan null.** Model klien opsional.
- **Enum + nullable (OpenAPI 3.1)**: `null` harus ikut tercantum di daftar enum; nullable diekspresikan sebagai `type: [..., "null"]` — kata kunci `nullable` tidak dipakai lagi.
- **Login satu jaringan**: batas 3 percobaan/menit per IP. Puluhan petugas di belakang satu Wi-Fi posko atau CGNAT operator akan saling mengunci. Minta petugas masuk sebelum hari H; naikkan `LOGIN_TANPA_CAPTCHA_PER_MENIT` hanya lewat docs/22.

## ⚠️ Jebakan backend
- **Data impor**: koordinat ZONA AIR placeholder; frekuensi campur koma/titik; penginapan tanpa zona; subposko 21/22 tanpa zona. Tandai `[VERIFIKASI]`, jangan menebak.
- **Sistem lama membocorkan akun subposko** lewat API peta publik; itulah alasan AntiBocor ada.
- **Zona waktu sesi PostgreSQL** harus sama dengan aplikasi; bila tidak, semua waktu meleset 8 jam tanpa terlihat di tes round-trip.
- **`/sync/push` melewati controller**: setiap Policy endpoint langsung wajib ditegakkan ulang di `TerimaKejadian`; validasi per item di dalam batas per item, bukan di FormRequest.
- **Periksa duplikat sebelum keadaan**; jika terbalik, kirim ulang ditolak oleh keadaan yang diubah kiriman pertama.
- **`FOR UPDATE` tidak mengunci baris yang belum ada**: tangkap 23505 sebagai duplikat.
- **Scope tanpa cabang organisasi** membuat koordinator mitra melihat semuanya; `null === null` membuat akun tak tertaut dianggap "yang ditugaskan".
- **UNIQUE/EXCLUDE tanpa aturan validasi** muncul sebagai 500; `nullable` pada kolom NOT NULL juga.
- **PHP `$a + $b`** mempertahankan nilai kiri: taruh amplop kejadian di kiri payload.
- **403 menjadi 500**: Laravel mengubah `AuthorizationException` sebelum render; cocokkan kedua kelas.
- **bytea** dibaca sebagai stream sekali pakai; **`max(uuid)`** tidak ada di PostgreSQL, jadi jangan `latestOfMany`.
- **jsonb** berdefault masih `null` sampai `refresh()`; **byte NUL** ditolak jsonb/text; payload `{}` menjadi array kosong, pakai `present`.
- **`Storage::put/delete`** mengembalikan `false`, tidak melempar; periksa hasilnya. Periksa isi gambar, bukan hanya base64.
- **dompdf** tidak merender `<svg>` sebaris: QR lewat data URI, dan lihat PDF-nya, status 200 tidak membuktikan apa pun.
- **WhatsApp mengirim ulang** bila tidak dijawab 200 dengan cepat: simpan, jawab, proses di antrean.
- **Satu tarif AI untuk dua model** (`AI_TARIF_*`): biaya harian bisa salah hitung bila model draf dan chat berbeda harga.

## ⚠️ Jebakan frontend
- **Enkripsi SQLite bisa diam-diam mati** bila build hook salah; `PRAGMA key` tanpa sandi aktif tidak menimbulkan galat. Periksa `PRAGMA cipher` saat mulai dan hentikan aplikasi bila kosong.
- **Tile OpenStreetMap**: server publiknya melarang unduhan massal/offline, boleh memblokir tanpa pemberitahuan, dan tidak menjamin layanan. Cukup untuk pengembangan; hari H butuh penyedia sendiri atau berbayar (T-07).
- **Web tanpa drift**: pencatat offline disembunyikan.
- **401 saat offline**: jangan sentuh antrean.
- **Haul aktif** dari `/me` atau pull; data acuan difilter `haul_id`.
- **Pekerjaan latar dibatasi OS** (terutama iOS dan mode hemat baterai): jangan janjikan sinkron saat aplikasi tertutup.
