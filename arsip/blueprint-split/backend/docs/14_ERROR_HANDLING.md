# 14 — ERROR_HANDLING

Envelope dan daftar `code`: `../kontrak/KONTRAK.md` § Format error (rumah tunggal; jangan salin). Di sini: cara backend memetakannya.

| Sumber | Pemetaan | Ke pengguna | Ke log |
|---|---|---|---|
| `ValidationException` | 422 `validasi`, `details` per field (pesan Bahasa Indonesia dari `lang/id`) | ya | tidak |
| `AuthenticationException` | 401 `tidak_sah` | ya | tidak |
| `AuthorizationException` / Policy | 403 `di_luar_lingkup` + `details.butuh` | ya | ya (info: siapa mencoba apa) |
| `ModelNotFound` (termasuk di luar lingkup) | 404 `tidak_ditemukan` | ya | tidak |
| `DomainException` turunan (`StatusTidakSesuai`, `RuteTidakBersambung`, `KapasitasTerlampaui`, `FaseTidakAktif`, `DataHistorisKurang`) | kode HTTP & `code` sesuai kontrak, `details` dari exception | ya | warning |
| `AiTidakTersedia` (limit biaya, timeout, 5xx Claude) | 503 `ai_tidak_tersedia` | ya, pesan: "Fitur AI sementara tidak tersedia; data lain tetap berjalan" | error + metrik |
| Error layanan luar lain (WA, FCM) | tidak pernah ke pengguna HTTP; job retry 3× backoff | — | error + Horizon failed |
| Error tak terduga | 500 `internal`, pesan generik | ya | error + stack trace |

## Aturan
- Tidak ada stack trace, nama tabel, atau SQL di respons (juga di `APP_DEBUG=false` wajib di staging/produksi).
- `message` selalu Bahasa Indonesia, layak ditampilkan apa adanya oleh FE.
- Item `/sync/push` tidak pernah menggagalkan seluruh batch: tiap item membawa `status` + `error` sendiri; batch 200.
- Penyimpangan yang ditolak (`fase_tidak_aktif`, `kapasitas_terlampaui`) tetap dicatat ke `sync_penolakan` + `log_audit` untuk audit lapangan.
- Degradasi: tanpa Redis → snapshot dibangun sinkron dan di-cache file; tanpa AI → semua endpoint non-AI normal; tanpa FCM → pengumuman tetap terbit, push dicatat gagal.
