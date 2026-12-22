# Arsip kriteria — F-06 + F-12 Laporan & WA

> Diterima pada B3 (laporan, penugasan, retensi data anak) dan B7 (webhook WA
> bertanda tangan, draf AI, `jadikan-laporan`, perilaku saat AI mati/kuota habis).
> Verifikasi: `php artisan test --filter="Laporan|Wa"`.

## F-06 + F-12 Laporan & WA (`LaporanTest`, `WaTest`)
- Given webhook dengan tanda tangan sah dan `wa_msg_id` X, When dikirim 2×, Then 1 `pesan_wa`; tanda tangan salah → 403 dan 0 baris.
- Given `ClaudeFake` mengembalikan draf anak hilang, When job jalan, Then `status=draf_siap`, `draf_ai.jenis=anak_hilang`; When petugas `jadikan-laporan`, Then laporan `baru`, `pesan_wa.laporan_id` terisi, pesan `dijadikan_laporan`.
- Given laporan `baru`, When `tugaskan` relawan aktif, Then `ditugaskan_at` terisi; `PATCH status=baru` dari `selesai` → 409.
- Given laporan selesai 30 hari lalu dengan `data_anak` dan foto, When `HapusDataAnak` jalan, Then `data_anak=null`, file hilang, `data_anak_dihapus_at` terisi; 29 hari → utuh.
- Given `ClaudeFake` melempar limit, Then pesan tetap `baru`, tidak ada exception ke webhook.
- **Verifikasi:** `php artisan test --filter="Laporan|Wa"`.
- <!-- B3 (2026-12-14): butir `tugaskan` + 409 status mundur dan butir retensi `data_anak` sudah diterima (`tests/Feature/LaporanTest.php`). Sisa pada blok ini seluruhnya jalur WA/AI (F-12) dan dikerjakan di B7: webhook bertanda tangan, draf `ClaudeFake`, `jadikan-laporan`, serta perilaku saat limit AI. -->
