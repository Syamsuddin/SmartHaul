# 13 — TESTING

Perintah: docs/11. Kriteria: docs/23. Pola empat state: docs/26.

| Jenis | Cakupan wajib | Alat |
|---|---|---|
| Unit | `SyncWorker` (urutan, batch ≤ 500, hasil per item: diterima/duplikat/ditolak, backoff, 401 offline tidak menghapus antrean); Repository kejadian (`client_uuid` tetap pada kirim ulang, angka tertunda); `geo.dart` (lng/lat); `ApiError` pemetaan kode kontrak → teks | flutter_test, mocktail, drift in-memory |
| Widget | Tiap halaman ber-data (docs/26) menampilkan empat state; grid pencatat: ketukan menambah angka tertunda & tidak mengubah angka server; dialog konfirmasi pada terbitkan/nonaktifkan/batalkan; field sensitif absen → tidak crash | flutter_test |
| Golden | `GridPencatat`, `KartuAngka`, `BadgeStatus`, `EmptyState/ErrorState`, satu halaman per pola (daftar, detail, formulir, dasbor) pada 360×800 dan 1280×800 | golden_toolkit |
| Integration | `parkir_offline_test`: mode offline (dio palsu gagal) → 25 ketukan → online → 1 batch → 25 `diterima`; ulang kirim → 25 `duplikat`; 1 item `ditolak` tampil di Status sinkronisasi dengan pesan | integration_test |
| Kontrak | Model `api_client` di-decode dari contoh respons Prism untuk 97 operasi (uji smoke otomatis membaca `openapi.yaml`) | flutter_test + Prism |
| Kinerja | Waktu dingin → layar kerja ≤ 3 detik (profil di Android kelas menengah, dicatat manual per rilis) | `flutter run --profile` |

Cakupan minimum: 80% baris di `core/sync`, `core/db`, `features/*/data`. CI: `flutter analyze` + `flutter test` + golden harus hijau; integration test dijalankan sebelum rilis (docs/25).
