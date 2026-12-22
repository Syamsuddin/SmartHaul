# 06 — BUSINESS_PROCESS

Alur ujung ke ujung: **[FE]** aplikasi Flutter, **[API]** kontrak, **[BE]** backend. Peran: docs/05. Data: docs/07. Arti kode error: `kontrak/KONTRAK.md`.

## P-01 Masuk & muat awal (F-16, F-17)
1. [FE] Login dengan `perangkat` = model + id instalasi; captcha hanya di web → [API] `POST /auth/login`.
2. [BE] Periksa batas laju → captcha (web) → kata sandi → terbitkan token.
3. [FE] Token ke secure storage → `GET /me` → `GET /sync/pull?sejak=<epoch>` dengan indikator progres → menu sesuai peran → layar kerja.

Gagal: 429 → hitung mundur `coba_lagi_detik` · pull putus → data sebagian dipakai dengan tanda "data belum lengkap", diulang otomatis · akun dinonaktifkan → token ditolak 401 · logout saat antrean tersisa → konfirmasi yang menyebut jumlahnya, baru token dan basis data lokal dihapus.

## P-02 Kejadian offline: pola umum (F-17)
Dipakai semua kejadian; alur lain hanya menyebut bedanya.
1. [FE] Satu ketukan → dalam satu transaksi lokal: buat `client_uuid`, simpan ke `antrean_kejadian`, angka tertunda bertambah, haptic. Tanpa jaringan.
2. [FE] SyncWorker mengirim batch ≤ 500 lewat [API] `POST /sync/push` saat konektivitas kembali, tiap 2 menit, atau lewat "Kirim sekarang".
3. [BE] Per item: periksa bentuk → **singkirkan duplikat** → periksa hak dan keadaan → simpan kejadian → hitung ulang proyeksi, dalam transaksi berkunci. Satu item gagal tidak menjatuhkan batch.
4. [FE] Per item: `diterima` → terkirim · `duplikat` → dianggap terkirim · `ditolak` → tampil di Status sinkronisasi dengan pesan kontrak, tidak diulang otomatis (kecuali `internal`, docs/14). Lalu pull delta.

Gagal: jaringan/timeout/500 → tetap antre, jeda 10 detik × percobaan (maks 5 menit) · 401 → antrean utuh, minta login saat online · penolakan dicatat di `sync_penolakan` setelah payload sensitif diredaksi.

## P-03 Mutasi kantong parkir (F-03)
Syarat: admin sudah menetapkan `haul.fase_aktif` (P-10).
[FE] Petugas memilih KP sekali → ketuk jenis × stiker (Bus/R4 +1, R2 +5) → P-02 → [BE] cap `fase` dari haul aktif, hitung ulang terisi → snapshot publik memuat status KP ≤ 30 detik kemudian.
Gagal: `fase_tidak_aktif` 409 · keluar > terisi → `kapasitas_terlampaui` 422, tercatat di log audit · KP nonaktif → 404.
Undo ≤ 5 detik = **kejadian balik**, bukan penghapusan.

## P-04 Laporan sampai selesai (F-06)
1. [FE] Formulir (jenis, prioritas, lokasi GPS/posko, deskripsi, foto ≤ 800 px) → P-02. Dari WhatsApp: P-05.
2. [BE] `baru` → [FE] koordinator menugaskan relawan aktif lingkupnya → `ditugaskan` (`ditugaskan_at` = ukuran SLA) → relawan `ditangani` → `selesai`.
3. [BE] Job harian menghapus `data_anak` dan foto 30 hari setelah `selesai_at`.

Gagal: status mundur → 409 · 422 dari sync → "Buka & koreksi" membuat kiriman baru dengan `client_uuid` baru; yang lama tetap `ditolak` · foto gagal dikompres → kirim tanpa foto + peringatan.

## P-05 Laporan dari WhatsApp (F-12)
[BE] Webhook Meta → verifikasi tanda tangan → simpan `pesan_wa` (unik per `wa_msg_id`) → jawab 200 → job menyusun draf AI → [FE] petugas memeriksa dan mengoreksi draf di Kotak masuk WA → `POST /pesan-wa/{id}/jadikan-laporan` → P-04. Pesan bertanya dijawab chatbot.
Gagal: tanda tangan salah → 403, tidak disimpan · AI mati atau kuota habis → pesan tetap `baru`, petugas mengetik manual · kiriman ulang Meta → diabaikan · balasan gagal terkirim → pesan tetap `baru`.

## P-06 Relawan: daftar → kartu → check-in (F-01)
1. [FE] Koordinator mendaftarkan relawan (NIK 16 digit, persetujuan, foto) → [BE] NIK dienkripsi, foto ke disk privat, status `calon`.
2. [FE] Koordinator melihat dokumen (tidak disimpan di perangkat, tiap akses tercatat) → verifikasi `aktif`/`ditolak` + catatan.
3. Penugasan ke posko/subposko → kartu PDF ber-QR dirender [BE], dibagikan lewat share sheet [FE].
4. Pindai QR → P-02 jenis `checkin` → jam check-in tampil di Tugas saya.

Gagal: NIK ganda → 422 · kartu atau penugasan untuk non-aktif → 409 · periode penugasan beririsan → 409 · check-in tanpa penugasan aktif → 404 · QR asing → ditolak di klien "QR tidak dikenal".

## P-07 Rute resmi (F-05)
[FE] Admin (web) membuat rute dengan `dasar_resmi` → menyusun ruas dengan drag-and-drop dan arah per ruas → `PUT /rute/{id}/jalur` → [BE] memeriksa P akhir ruas n = P awal ruas n+1 menurut arah → simpan → snapshot memuat satu garis per rute yang berlaku.
Gagal: putus → 422 `rute_tidak_bersambung`, tidak ada yang tersimpan, [FE] menyorot ruas setelah `putus_setelah_urutan` · masa berlaku beririsan → 409 · ruas nonaktif → 422.

## P-08 Stok, dapur, kunjungan, kondisi (F-02, F-04, F-05, F-07, F-09)
Semua lewat P-02. Kekhususan:
| Kejadian | Aturan |
|---|---|
| Mutasi logistik | Keluar > stok → 422. Turun melewati ambang → notifikasi koordinator **sekali**; penanda bersih saat stok naik lagi |
| Produksi dapur | Porsi masak dan salur dicatat terpisah; angka hari ini = jumlah kejadian |
| Kunjungan kesehatan | Jam dibulatkan; dirujuk ≤ jumlah; tidak ada kolom identitas pasien |
| Kondisi jalur | Policy yang sama ditegakkan di endpoint langsung dan di sync |
| Kondisi fasilitas | Relawan boleh mengubah kondisi, bukan data fasilitas |

## P-09 Pengumuman (F-18)
Draf → [FE] dialog konfirmasi yang menyebut sasaran → `POST /pengumuman/{id}/terbitkan` dengan `konfirmasi=true` → [BE] terbit → push **setelah** transaksi → masuk snapshot bila publik.
Gagal: tanpa konfirmasi → 422 · koordinator menerbitkan sasaran publik → 403 (tombolnya tidak dirender) · push gagal → pengumuman tetap terbit.

## P-10 Menyiapkan haul (F-16, F-14)
Admin membuat periode haul → mengaktifkannya (tepat satu yang aktif) → menetapkan zona stiker dan rute dari edaran resmi → pada hari H memindah `fase_aktif` kedatangan → kepulangan → setelah haul mengisi data historis.
Gagal: mengaktifkan haul kedua → 409, haul lama harus diselesaikan dulu · lupa memindah fase → mutasi parkir ditolak massal; dasbor wajib menampilkan fase aktif dengan jelas.
Status kode: endpoint alur ini belum ada (docs/03 G-01).

## P-11 Info publik & chatbot (F-10, F-15)
[BE] Job tiap 30 detik membangun snapshot dari proyeksi → cache → laman Blade dan `GET /publik/snapshot` membaca cache yang sama → `POST /publik/chat` menjawab hanya dari snapshot + FAQ resmi.
Gagal: cache kosong → dibangun sinkron sekali, dijaga kunci · AI mati → 503, laman menampilkan FAQ statis.
