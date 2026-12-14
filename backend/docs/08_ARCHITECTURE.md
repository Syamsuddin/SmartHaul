# 08 — ARCHITECTURE

Pola & lapisan. Stack & versi: docs/09. Endpoint: `../kontrak/openapi.yaml`; aturan kontrak: docs/27.

## Lapisan
`routes/api.php` → `Middleware (auth:sanctum, lingkup, throttle)` → `Controller tipis + FormRequest` → `Action` (satu kelas per use-case, mis. `App\Actions\Parkir\CatatMutasiParkir`) → `Model Eloquent (+ PostGIS cast)` → `PostgreSQL`. Keluar: `API Resource` per peran. Samping: `Jobs` (Horizon) untuk AI, WA, FCM, snapshot, housekeeping; `routes/web.php` hanya landing publik Blade.

## Tanggung jawab
- **Controller**: validasi (FormRequest), otorisasi (`$this->authorize`), panggil satu Action, kembalikan Resource. Tanpa logika.
- **Action**: aturan bisnis + transaksi. Kejadian: `CatatKejadian` generik memeriksa `client_uuid` (idempoten) lalu memanggil Action spesifik; proyeksi dihitung ulang di Action yang sama (`HitungTerisiKp`, `HitungStok`).
- **Policy + middleware `lingkup`**: peran lalu lingkup (docs/05); query dibatasi lewat scope Eloquent `->dalamLingkup($user)` agar data di luar lingkup tidak pernah terambil, bukan hanya ditolak.
- **Resource**: `SnapshotResource` & semua `*PublikResource` hanya kolom tampilan; `RelawanResource` menghilangkan field sensitif per peran (`when`), tidak mengirim `null`.
- **Jobs**: `SusunDrafAi`, `BuatRingkasanAi`, `HitungPrediksi`, `BangunSnapshotPublik` (tiap 30 detik, Redis + file), `KirimPush`, `HapusDataAnak` (harian), `NotifikasiAmbang`, `BersihkanSyncPenolakan`.
- **Service luar** di `App\Services\{Claude,WhatsApp,Fcm}` dengan interface + fake untuk tes; semua kunci dari `config/services.php` ← `.env`.

## Keputusan kunci (+ alasan)
| Keputusan | Alasan |
|---|---|
| Kejadian append-only + proyeksi cache | Tiga petugas offline di gerbang berbeda tidak saling menimpa; angka bisa dihitung ulang; audit gratis |
| `client_uuid` dibuat FE | Satu-satunya cara idempotensi yang bertahan saat sinyal putus di tengah kirim |
| Snapshot publik dari job, bukan per request | Jutaan jemaah tidak boleh menyentuh DB; origin ≤ 2 req/menit |
| Landing publik Blade ringan, dasbor di Flutter | Halaman jemaah harus ≤ 200 KB; mengikuti pola sistem lama yang terbukti; bundel Flutter Web terlalu berat untuk sinyal buruk |
| PostGIS, bukan kolom lat/lng | Jalur/persimpangan/KP perlu pemeriksaan bersambung, jarak, dan GeoJSON asli |
| Dua tabel zona (koordinasi vs stiker) | Dua konsep berbeda yang kebetulan senama di lapangan; satu kolom `zona_id` akan salah pakai |
| AI hanya dari job, dengan `pemakaian_ai` | Batas biaya, retry, dan degradasi anggun (503 → modul tetap jalan) |
| Tidak ada DELETE data induk | Keramaian = salah pencet; nonaktifkan lebih aman, relasi tetap utuh |

## Integrasi eksternal
WhatsApp Business Cloud API (webhook masuk, kirim balasan chatbot) · Claude API (draf, ringkasan, penjelasan prediksi, chat) · Firebase Cloud Messaging (topik publik/petugas/zona/org) · OpenStreetMap tile (diakses klien, bukan server) · Portal parkir & poskes lama: impor awal lewat seeder + snapshot JSON untuk transisi [TERBUKA].

## Peta rute
Rumah tunggal: `../kontrak/openapi.yaml` (97 operasi, `x-asal` per path). Landing: `GET /` (Blade), `GET /peta` (Blade+Leaflet, membaca `/api/v1/publik/snapshot`). Tidak ada rute lain di `web.php`.
