# 13 — TESTING

Perintah: docs/11. Kriteria per fitur: docs/23.

## Backend
| Jenis | Cakupan wajib |
|---|---|
| Feature | Tiap alur docs/06, jalur sukses dan gagal; lingkup (data zona lain tidak tampil di daftar **dan** 403 saat diubah); transisi status; idempotensi (kirim 2× → 1 baris, hasil `duplikat`) |
| Kontrak | Respons tiap operasi yang berkode divalidasi Spectator terhadap `kontrak/openapi.yaml`. Uji juga tiap nilai enum `jenis` sync: celah G-03 dan G-04 lolos karena ini tidak diuji |
| AntiBocor | Snapshot, laman Blade, dan konteks chat tidak memuat akun, NIK, alamat, HP, email, token; `RelawanResource` untuk peran tanpa hak tidak memuat field sensitif |
| Unit | Proyeksi terisi dan stok, rute bersambung (searah/berlawanan), batas biaya AI, statistik prediksi, penyamaran |
| Retensi | Clock palsu: hari ke-29 tidak dihapus, hari ke-30 dihapus beserta berkas |
| Layanan luar | Selalu `*Palsu`; tidak ada tes yang memanggil layanan berbayar |
| Beban | k6 ke snapshot: p95 < 100 ms, origin ≤ 4 hit dalam 2 menit; hanya bermakna di belakang Nginx |

## Frontend
| Jenis | Cakupan wajib |
|---|---|
| Unit | SyncWorker (batch ≤ 500, hasil per item, backoff, 401 tidak menghapus antrean); `client_uuid` tetap pada kirim ulang; `geo.dart`; peta kode error → teks |
| Enkripsi | Basis data yang dibuka tanpa kunci harus gagal; `PRAGMA cipher` tidak kosong saat aplikasi mulai |
| Widget | Empat state tiap halaman ber-data; ketukan grid menambah angka tertunda, bukan angka server; dialog konfirmasi; field sensitif absen tidak membuat crash |
| Golden | Komponen inti dan satu halaman per pola, 360×800 dan 1280×800 |
| Integrasi | Offline 25 ketukan → online → 1 batch → 25 `diterima`; kirim ulang → 25 `duplikat`; 1 `ditolak` tampil dengan pesan |
| Kontrak | Model hasil codegen mendekode contoh Prism untuk 97 operasi |

## Ujung ke ujung (sejak P3)
Uji integrasi di atas dijalankan sekali terhadap **backend nyata** dengan `DemoSeeder`, bukan hanya dio palsu atau Prism. Prism mengikuti kontrak sehingga tidak bisa mengungkap backend yang menyimpang.

## Ambang
Cakupan ≥ 80% baris di `app/Actions`, `app/Support`, `core/sync`, `core/db`, dan `features/*/data`. CI menolak PR bila tes, `Kontrak`, `AntiBocor`, analisis, atau validator blueprint merah.
