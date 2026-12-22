# Arsip kriteria terima — F-17 Sinkronisasi

Diterima pada slice B2 (2026-12-14); penegakan berpindah ke test suite
(`php artisan test --filter=Sync`).

## F-17 Sinkronisasi (`SyncTest`)
- Given batch 500 item campuran, When `POST /sync/push` 2× dengan isi sama, Then total baris kejadian = jumlah item unik, respons kedua semua `duplikat` dengan `server_id` sama, waktu < 3 detik.
- Given haul tanpa `fase_aktif`, When item `mutasi_parkir` dikirim, Then item `ditolak` 409 `fase_tidak_aktif`, item lain dalam batch tetap `diterima`, baris masuk `sync_penolakan`. (Koreksi 2026-12-14: kriteria semula mengandaikan klien mengirim `fase`; kontrak `MutasiParkirInput` tidak punya field itu — server yang mencap fase dari haul aktif.)
- Given relawan, When `GET /sync/pull?sejak=`, Then hanya penugasan & laporan miliknya + data acuan; tanpa relawan lain.
- **Verifikasi:** `php artisan test --filter=Sync`.

