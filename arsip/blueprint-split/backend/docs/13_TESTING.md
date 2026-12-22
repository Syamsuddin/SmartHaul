# 13 — TESTING

Perintah: docs/11. Kriteria per fitur: docs/23. DoD: docs/24.

| Jenis | Cakupan wajib | Alat |
|---|---|---|
| Feature (HTTP) | Tiap alur docs/06 happy + gagal; otorisasi lingkup (koordinator zona A → data zona B = 403 **dan** tidak tampil di daftar); transisi status laporan; idempotensi `client_uuid` (kirim 2× → 1 baris, hasil `duplikat`) | PHPUnit + RefreshDatabase (PostGIS di CI lewat Docker) |
| Kontrak | Setiap respons endpoint yang diuji divalidasi Spectator terhadap `../kontrak/openapi.yaml` (`$this->assertValidResponse`) | Spectator |
| AntiBocor | `GET /publik/snapshot` dan `GET /peta` (Blade) tidak memuat kunci `user`, `password`, `nik`, `alamat`, `hp`, `email`, `token`; `RelawanResource` untuk peran petugas/relawan tidak memuat `nik`, `alamat`, `tanggal_lahir` | PHPUnit (pemindaian JSON rekursif) |
| Unit | `HitungTerisiKp`, `HitungStok`, `RuteBersambung` (searah/berlawanan, putus di n), `BatasBiayaAi`, `PrediksiStatistik` (median & rentang), penyamaran NIK/HP | PHPUnit |
| Job | `HapusDataAnak` dengan `Carbon::setTestNow` (29 hari: tidak dihapus; 30: dihapus + file privat hilang); `BangunSnapshotPublik` menghasilkan 638 titik dari seeder | PHPUnit + Storage::fake |
| Layanan luar | Selalu `Fake` (Claude, WA, FCM); satu test kontrak HTTP per layanan di-skip tanpa kunci | — |
| Beban | `tests/k6/snapshot.js`: 2.000 VU 2 menit, p95 < 100 ms dari Nginx cache, origin ≤ 2 req/menit | k6 |

Cakupan minimum: 80% baris di `app/Actions` dan `app/Support`. CI menolak PR bila `Kontrak` atau `AntiBocor` merah.
