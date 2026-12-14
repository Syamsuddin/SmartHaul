# 06 — BUSINESS_PROCESS

Alur sisi klien. Alur server: `backend/docs/06`. Kode error: `../kontrak/KONTRAK.md`.

## Pencatat gerbang KP offline (F-03, F-17)
Happy: petugas membuka KP yang ditugaskan (dipilih sekali, diingat) → grid jenis × stiker → ketukan: buat `client_uuid`, tulis `antrean_kejadian(jenis=mutasi_parkir, target_id=KP, payload{arah, jenis, jumlah, zona_stiker_id, waktu})` dalam satu transaksi drift, haptic, angka tertunda +n → SyncWorker (konektivitas kembali / tiap 2 menit / tombol "Kirim sekarang") kirim batch → `diterima`: status terkirim, angka server diperbarui dari respons; `duplikat`: status duplikat (dianggap terkirim).
Gagal: `ditolak` 409 `fase_tidak_aktif` / 422 `kapasitas_terlampaui` → status ditolak + `kode_error`, muncul di Status sinkronisasi dengan pesan kontrak; tidak diulang otomatis · timeout/jaringan → tetap antre, `percobaan`+1, backoff 10 detik × percobaan (maks 5 menit) · token 401 saat offline → antrean utuh, minta login saat online.
Pengaman: tombol "Undo" 5 detik membuat kejadian balik (arah berlawanan, jumlah sama) — bukan menghapus kejadian.

## Buat laporan offline (F-06)
Happy: formulir (jenis, prioritas, lokasi: ambil GPS bila ada / pilih posko, deskripsi, foto dikompres ≤ 800 px) → simpan lokal + `antrean_kejadian(jenis=laporan)` → kirim → `server_id` → Detail laporan mengikuti `laporan_saya` dari pull.
Gagal: foto gagal kompres → kirim tanpa foto + peringatan · 422 validasi → status ditolak, formulir dapat dibuka ulang dari Status sinkronisasi untuk dikoreksi (membuat `client_uuid` baru hanya untuk kiriman yang dikoreksi).

## Masuk & muat awal (F-16, F-17)
Happy: login (`perangkat` = model + id instalasi; captcha hanya web) → token ke secure storage → `/me` → pull penuh (`sejak` = epoch) dengan indikator progres bytes → shell menu sesuai peran → layar kerja.
Gagal: 429 → tampilkan `coba_lagi_detik` · pull gagal di tengah → data sebagian tetap dipakai, tanda "data belum lengkap", ulang otomatis · logout → hapus token + DB lokal setelah konfirmasi bila masih ada antrean (tampilkan jumlahnya).

## Verifikasi relawan & kartu (F-01)
Happy: koordinator buka Daftar relawan (filter calon) → detail → lihat dokumen (dimuat dari endpoint, tidak di-cache) → Verifikasi aktif/ditolak dengan catatan → kartu: `GET /relawan/{id}/kartu` → tampil PDF → bagikan/cetak via share sheet.
Gagal: 409 kartu untuk non-aktif → tombol tidak dirender; 403 → pesan kontrak.

## Check-in QR (F-01)
Happy: relawan/koordinator pindai QR kartu → `antrean_kejadian(jenis=checkin, payload{qr_token, penugasan_id?, waktu, lat, lng})` → terkirim → Tugas saya menampilkan jam check-in.
Gagal: QR bukan format SmartHaul → pesan "QR tidak dikenal" · 404 tanpa penugasan aktif → ditolak + pesan.

## Terbitkan pengumuman (F-18)
Happy: draf → tombol Terbitkan → dialog konfirmasi menampilkan sasaran & jumlah penerima perkiraan → `konfirmasi=true` → terbit.
Gagal: sasaran publik oleh koordinator → tombol tidak dirender; 403 → pesan.

## Susun rute (F-05, admin web)
Happy: pilih rute → daftar J berurutan dengan drag-and-drop, arah per ruas, pratinjau garis di peta → Simpan → `PUT /rute/{id}/jalur`.
Gagal: 422 `rute_tidak_bersambung` → sorot ruas setelah `putus_setelah_urutan` dengan warna error dan pesan.
