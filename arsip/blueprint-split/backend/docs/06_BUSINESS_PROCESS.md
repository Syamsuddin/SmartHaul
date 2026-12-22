# 06 — BUSINESS_PROCESS

Alur utama. Peran: docs/05. Data: docs/07. Kode error: `../kontrak/KONTRAK.md`.

## Laporan dari WhatsApp (F-12 → F-06)
Happy: Meta POST `/webhook/wa` → verifikasi `X-Hub-Signature-256` → simpan `pesan_wa` (UNIQUE `wa_msg_id`) → jawab 200 → job `SusunDrafAi` memanggil Claude dengan instruksi + isi pesan → `draf_ai` + `keyakinan_ai`, status `draf_siap` → petugas `POST /pesan-wa/{id}/jadikan-laporan` (boleh koreksi) → `laporan` status `baru` → `POST /laporan/{id}/tugaskan` → `ditugaskan` (catat `ditugaskan_at`) → relawan `PATCH` `ditangani` → `selesai` (`selesai_at`) → job harian menghapus `data_anak` + foto 30 hari setelah `selesai_at`.
Gagal: tanda tangan salah → 403, tidak disimpan · AI gagal/`ai_tidak_tersedia` → pesan tetap `baru` tanpa draf, petugas mengetik manual · pesan `jenis=tanya` → dijawab chatbot (F-15) dan `tanya_dijawab` · pesan ganda (retry Meta) → diabaikan oleh UNIQUE · transisi status mundur (selesai → baru) → 409 `status_tidak_sesuai`.

## Mutasi kantong parkir offline (F-03, F-17)
Happy: FE kirim `/sync/push` item `mutasi_parkir` {KP, arah, jenis, jumlah, zona_stiker_id|null, client_uuid, waktu} → BE cek UNIQUE `client_uuid` → cek `haul.fase_aktif` → insert kejadian → hitung ulang `terisi_cache` KP (SUM masuk − keluar per jenis) → hasil `diterima` + `server_id` → job snapshot (tiap 30 detik) memuat status KP ke `/publik/snapshot`.
Gagal: duplikat → `duplikat` + `server_id` lama (bukan error) · fase bukan aktif → `ditolak` 409 `fase_tidak_aktif` (tetap dicatat di `log_audit` sebagai penyimpangan) · keluar > terisi → `ditolak` 422 `kapasitas_terlampaui` · KP nonaktif → 404.

## Rute resmi (F-05)
Happy: admin `POST /rute` {haul, fase, zona_stiker, dasar_resmi} → `PUT /rute/{id}/jalur` [ {jalur_id, arah} … ] → service `RuteBersambung` memeriksa untuk tiap pasangan berurutan: P akhir(n, sesuai arah) = P awal(n+1, sesuai arah) → simpan `rute_jalur` → snapshot menggabungkan geometri J menjadi satu LineString per rute.
Gagal: putus → 422 `rute_tidak_bersambung` {putus_setelah_urutan} tanpa menyimpan · jalur nonaktif → 422 validasi · rute tumpang tindih fase+zona dengan masa berlaku beririsan → 409.

## Relawan: registrasi → kartu → check-in (F-01)
Happy: koordinator `POST /relawan` (NIK 16 digit, persetujuan=true, foto base64) → NIK dienkripsi + `nik_hash` UNIQUE, foto ke disk privat, status `calon` → `POST /relawan/{id}/verifikasi` aktif → `POST /penugasan` → `GET /relawan/{id}/kartu` render PDF (dompdf) dengan QR = `qr_token` → di lapangan `POST /checkin` {qr_token, client_uuid} → `penugasan.checkin_at`.
Gagal: NIK duplikat → 422 `validasi` {nik} · kartu untuk `calon/ditolak/nonaktif` → 409 · penugasan untuk relawan non-aktif → 409 · penugasan ganda periode beririsan → 409 · check-in tanpa penugasan aktif → 404.

## Stok logistik & ambang (F-02)
Happy: `POST /mutasi-logistik` → `stok_cache` = Σ masuk − Σ keluar → bila `stok_cache < ambang_min` dan belum ada notifikasi 6 jam terakhir → job `NotifikasiAmbang` kirim FCM ke koordinator organisasi.
Gagal: keluar > stok → 422 `kapasitas_terlampaui` · barang nonaktif → 404.

## Pengumuman publik (F-18)
Happy: admin `POST /pengumuman` draf → `POST /pengumuman/{id}/terbitkan` {konfirmasi:true} → status `terbit`, `terbit_at` → job FCM topik `publik`/`petugas`/`zona:{id}`/`org:{id}` → masuk snapshot.
Gagal: `konfirmasi` false/absen → 422 · koordinator menerbitkan sasaran `publik` → 403 `di_luar_lingkup` · pengumuman dicabut → hilang dari snapshot pada siklus berikutnya.

## Snapshot publik & chatbot (F-10, F-15)
Happy: job `publik:snapshot` tiap 30 detik membangun JSON dari proyeksi (bukan query berat per request) → disimpan di Redis + file → `GET /publik/snapshot` melayani dari cache dengan `Cache-Control` → `POST /publik/chat` (rate limit 10/menit/IP) memberi Claude: snapshot ringkas + FAQ resmi + pertanyaan → jawaban; bila tak terjawab `arahkan_ke_posko=true`.
Gagal: Redis kosong → bangun sinkron sekali lalu cache · AI mati → 503 `ai_tidak_tersedia`, FE publik menampilkan FAQ statis.
