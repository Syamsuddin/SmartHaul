# 21 — SECURITY_RULES

Peran & lingkup: docs/05. Skema auth: `kontrak/KONTRAK.md`. Variabel: docs/10. Perubahan pada dokumen ini = gerbang manusia (docs/22).

## Auth & otorisasi (backend)
- Token Sanctum satu per perangkat, TTL 30 hari, dicabut saat logout dan saat akun dinonaktifkan.
- Throttle login: 3/menit/IP tanpa captcha, 5/menit/IP dengan captcha lolos, 10/jam/akun; saat terkunci, peristiwanya dicatat di `log_audit`.
- Captcha wajib bila `X-Client: web` dan diverifikasi ke penyedia. Header itu dikendalikan klien; karena itu jalur tanpa captcha dibatasi lebih ketat.
- Setiap endpoint ber-token melewati Policy **dan** scope lingkup. Jalur `/sync/push` menegakkan Policy yang sama per item.
- Kata sandi di-hash oleh Laravel (bcrypt bawaan). Dokumen lama menyebut argon2id, tetapi kode tidak mengaturnya.

## Validasi input (backend)
FormRequest untuk semua tulis · NIK 16 digit · koordinat dalam kotak Kalsel (lng 113–117, lat −5…−1) · jumlah parkir 1–50 · pas foto ≤ 1 MB, KTP ≤ 2 MB, jenis diperiksa dari isi · pengumuman ≤ 2000 karakter · batch sync ≤ 500.

## Data pribadi (UU PDP 27/2022)
| Data | Server | Perangkat |
|---|---|---|
| NIK | terenkripsi; `nik_hash` ber-pepper untuk keunikan; penuh hanya admin/koordinator lingkup | tampil bila dikirim; tidak disalin otomatis |
| Foto KTP & pas foto | disk privat, nama acak, akses lewat endpoint berotorisasi, tiap akses diaudit | hanya di memori; layar dilindungi dari tangkapan layar (Android) [ASUMSI] |
| Alamat, tanggal lahir, golongan darah, HP | dihilangkan dari respons bagi peran tanpa hak | model opsional |
| Data & foto anak | hanya admin/koordinator lingkup/relawan bertugas; **dihapus 30 hari setelah selesai** | foto dihapus setelah terkirim |
| Pesan WA | nomor tersamar di API; isi ke Claude tanpa nomor; hapus 90 hari setelah haul [ASUMSI, job belum ada] | tidak disimpan |
| Persetujuan | `relawan.persetujuan_at` wajib | centang eksplisit di formulir |

Hak subjek data: koreksi lewat koordinator; penghapusan atas permintaan tertulis, dilakukan admin dan dicatat.

## Penyimpanan di perangkat (frontend)
- Token dan kunci basis data (acak per instalasi) di secure storage; basis data drift terenkripsi dan diverifikasi saat mulai (docs/16).
- Logout menghapus token dan basis data lokal; bila antrean tersisa, konfirmasi menyebut jumlahnya.
- HTTPS saja; `http` hanya di flavor dev. Tidak ada log berisi body di rilis. Tidak ada NIK/HP di query string.
- Pencadangan otomatis OS dimatikan untuk basis data lokal.
- Certificate pinning [TERBUKA], pasca-MVP.

## Publik & penyalahgunaan (backend)
- `/publik/*` hanya kolom tampilan; `AntiBocor` wajib hijau.
- Chat publik 10/menit/IP; konteksnya hanya snapshot dan FAQ. Snapshot dilayani cache Nginx.
- Webhook WA: verifikasi HMAC sebelum menyimpan; body ≤ 1 MB.
- HTTPS + HSTS; CSP ketat untuk Blade (aset lokal dan penyedia tile).
- Batas biaya AI harian diperiksa sebelum tiap panggilan.

## Rahasia
Hanya di `.env` server. `NIK_PEPPER` dan `APP_KEY` tidak pernah diganti tanpa migrasi terencana: NIK lama tidak akan terbaca. Token WA dan kunci AI dirotasi setelah haul. Keystore dan sertifikat store dipegang Tim Induk.

## Repo publik
Repo ini terbuka. Jangan commit dump basis data, `.env`, berkas Firebase, atau data relawan. Data posko dan penginapan sudah ada di `data/`; izinnya masih T-02.
