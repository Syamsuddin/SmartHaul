# 14 — ERROR_HANDLING

Envelope & daftar `code`: `../kontrak/KONTRAK.md` (rumah tunggal). Di sini: perilaku klien.

| Situasi | Perilaku UI | Antrean |
|---|---|---|
| Tanpa jaringan / timeout pada kejadian | Tidak ada dialog; badge "belum terkirim" naik; snackbar singkat hanya saat tombol "Kirim sekarang" | tetap antre, backoff |
| Tanpa jaringan pada operasi online-only | `ErrorState` "Butuh sinyal" dengan tombol Coba lagi; batas tunggu 10 detik, tidak ada spinner tanpa akhir | — |
| 401 | Online: layar masuk, antrean dipertahankan; offline: lanjut bekerja, tanda "sesi perlu diperbarui" | utuh |
| 403 `di_luar_lingkup` | Tampilkan `message` kontrak; sembunyikan aksi serupa di sesi ini | — |
| 409 / 422 pada item sync | Item `ditolak` + `kode_error`; tampil di Status sinkronisasi dengan `message` dan tombol "Buka & koreksi" (laporan) atau "Mengerti" (mutasi) | tidak diulang otomatis |
| 422 `validasi` pada formulir online | Pesan per field dari `details` | — |
| 429 | Pesan dengan hitung mundur `coba_lagi_detik` | — |
| 503 `ai_tidak_tersedia` | `EmptyState` khusus "Fitur AI sementara tidak tersedia; data lain tetap berjalan" | — |
| 500 / tak dikenal | `ErrorState` generik + id permintaan (`X-Request-Id`) untuk dilaporkan | kejadian tetap antre |
| Crash | `runZonedGuarded` + pencatatan lokal; tidak pernah menampilkan stack trace | — |

Aturan: semua teks error berasal dari `message` kontrak atau `core/errors/error_text.dart` (Bahasa Indonesia); tidak ada `toString()` exception di UI; kejadian lokal tidak pernah dihapus karena error jaringan.
