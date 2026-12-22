# 21 — SECURITY_RULES

Peran & lingkup: docs/05. Skema auth & kode error: `../kontrak/KONTRAK.md`.

## Auth & otorisasi
- Sanctum bearer, satu token per `perangkat`, TTL 30 hari (`SANCTUM_TOKEN_TTL_DAYS`), dicabut saat logout dan saat `pengguna.aktif=false`.
- Throttle login per IP: 5/menit bagi dasbor web yang captcha-nya lolos, 3/menit bagi klien tanpa captcha (aplikasi petugas) — kontrak/KONTRAK.md baris 60; ditambah 10/jam per akun; lockout 15 menit setelah 10 gagal (dicatat `log_audit`). Captcha wajib bila `X-Client: web`, dan **diverifikasi** ke penyedia (reCAPTCHA), bukan sekadar dicek terisi. Header `X-Client` dikendalikan klien, jadi menghilangkannya memang melewati captcha — dan justru itulah sebabnya jalur tanpa captcha dibatasi lebih ketat: keduanya tidak dapat dihindari sekaligus.
- Setiap endpoint ber-token lewat Policy **dan** scope `dalamLingkup`; tidak ada endpoint yang mengandalkan filter dari klien.
- Petugas hanya endpoint modulnya (middleware `modul:parkir` dsb.).

## Validasi input
FormRequest untuk semua tulis; NIK `^[0-9]{16}$`; geometri divalidasi `ST_IsValid` dan berada dalam bbox Kalsel (CHECK); `jumlah` mutasi 1–50 (parkir) / > 0 (logistik); ukuran foto ≤ 1 MB (pas foto) / 2 MB (KTP), MIME jpeg/png diverifikasi dari isi; `isi` pengumuman ≤ 2000; batch sync ≤ 500.

## Rahasia
Semua kunci di `.env` (docs/10), tidak di repo/log/respons; rotasi `WA_ACCESS_TOKEN` dan `ANTHROPIC_API_KEY` setelah haul; `NIK_PEPPER` tidak pernah diganti tanpa migrasi ulang `nik_hash`.

## Data pribadi (UU PDP 27/2022)
| Data | Perlindungan |
|---|---|
| `relawan.nik` | `Crypt::encrypt` → bytea; `nik_hash = sha256(nik + NIK_PEPPER)` untuk unik; dikirim penuh hanya ke admin/koordinator lingkup, tersamar `****1234` ke lainnya |
| Foto KTP & pas foto | disk `private` (di luar `public/`), nama file acak, akses hanya `GET /relawan/{id}/dokumen/{jenis}` berotorisasi; setiap akses dicatat `log_audit(aksi=lihat_dokumen)` |
| `alamat`, `tanggal_lahir`, `golongan_darah`, `hp` | dihilangkan dari Resource untuk peran tanpa hak |
| `laporan.data_anak`, `foto_path` | hanya admin/koord lingkup/relawan ditugaskan; **dihapus otomatis 30 hari setelah `selesai_at`** (job harian, file ikut dihapus, `data_anak_dihapus_at` diisi) |
| `pesan_wa.dari_hp`, `isi` | `dari_hp` tersamar di API; isi dikirim ke Claude tanpa nomor; dihapus 90 hari setelah haul selesai [ASUMSI] |
| `pengguna.password` | argon2id |
| Persetujuan | `relawan.persetujuan_at` wajib; teks kebijakan privasi di landing dan di aplikasi |
| Hak subjek data | koreksi lewat koordinator; penghapusan = `nonaktif` + penghapusan NIK/foto atas permintaan tertulis (admin, dicatat) |

## Publik & abuse
- `/publik/*` hanya kolom tampilan; AntiBocor test (docs/13) wajib hijau; tidak ada popup server-side yang membawa data akun.
- Rate limit: `/publik/chat` 10/menit/IP; `/publik/snapshot` dilayani cache (Nginx `proxy_cache` 30 detik) — origin dilindungi.
- Webhook WA: verifikasi `X-Hub-Signature-256` (HMAC `WA_APP_SECRET`), throttle 600/menit, body ≤ 1 MB.
- HTTPS wajib, HSTS 1 tahun, redirect 80→443; header `X-Content-Type-Options`, `Referrer-Policy`, CSP ketat untuk Blade (hanya aset lokal + tile OSM).
- Batas biaya AI harian (`AI_BIAYA_HARIAN_USD`) ditegakkan di `BatasBiayaAi` sebelum tiap panggilan.
