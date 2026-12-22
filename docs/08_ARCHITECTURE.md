# 08 — ARCHITECTURE

Pola, lapisan, dan keputusan. Stack: docs/09. Struktur folder: docs/12. Daftar endpoint: `kontrak/openapi.yaml`; aturan kontrak: docs/27.

## Gambaran satu kesatuan
```
 Jemaah ──► Nginx cache ──► Laman Blade + /publik/snapshot ─┐
                                                            │
 Petugas/Relawan/Koordinator/Admin                          ▼
 Flutter ─ drift (lokal) ─ SyncWorker ─► kontrak/openapi.yaml ─► Laravel API ─► PostgreSQL + PostGIS
     └──── operasi online-only (dio) ──►       (97 operasi)         │
                                                                    └► Redis antrean ─► job: snapshot, AI, WA, push, retensi
 WhatsApp (Meta) ─► webhook bertanda tangan ─────────────────────►──┘
```
Kontrak adalah satu-satunya sambungan. Frontend tidak tahu tabel; backend tidak tahu layar.

## Backend — lapisan
`routes/api.php` → `auth:sanctum`, middleware `modul`, throttle → Controller tipis + FormRequest → **Action** (satu kelas per use-case) → Model Eloquent (cast PostGIS) → PostgreSQL. Keluar lewat API Resource per peran.
- **Action**: aturan bisnis + transaksi. Kejadian lewat `Support\Kejadian::catat` (idempoten `client_uuid`), proyeksi dihitung di transaksi yang sama.
- **Policy + scope `dalamLingkup($pengguna)`**: data di luar lingkup tidak pernah terambil, bukan sekadar ditolak. Scope wajib gagal-tertutup.
- **Resource**: field sensitif dihilangkan menurut peran. Snapshot publik memilih kolom tampilan secara eksplisit.
- **Job**: `BangunSnapshotPublik`, `SusunDrafAi`, `SusunRingkasanAi`, `HitungPrediksiHaul`; push dan balasan WA setelah transaksi.
- **Layanan luar** di `App\Services\{Claude,WhatsApp,Captcha,Push}`: satu interface, satu implementasi nyata, satu `*Palsu`. Bawaan selalu palsu; sakelar `*_NYATA` di docs/10.

## Frontend — lapisan
`presentation` (halaman, widget, provider Riverpod) → `domain` (use-case kecil, model tampilan) → `data` (Repository) → `drift` (sumber tampilan) dan `api_client` (hasil codegen).
- **Repository per modul**: membaca acuan dari drift, menulis kejadian ke `antrean_kejadian`, menghitung angka tertunda. Tidak memanggil HTTP untuk kejadian.
- **SyncWorker**: satu instance `keepAlive`; dipicu konektivitas, timer 2 menit, tombol, dan pekerjaan latar.
- **Operasi online-only** (Kotak masuk WA, Ringkasan AI, Prediksi, Susun rute, CRUD data induk, kartu PDF, dokumen relawan): `api_client` langsung, batas 10 detik, state "butuh sinyal".
- **Web**: online-only, tanpa drift. Repository punya implementasi kedua yang membaca API langsung; halaman tidak boleh tahu perbedaannya.
- **Router**: `go_router` dengan penjaga peran; layar awal menurut peran (docs/05).
- **Peta**: satu helper konversi koordinat `core/map/geo.dart`.

## Keputusan kunci (+ alasan)
| Keputusan | Alasan |
|---|---|
| Kejadian append-only + proyeksi | Petugas offline di gerbang berbeda tidak saling menimpa; angka bisa dihitung ulang; audit gratis |
| `client_uuid` dibuat klien saat baris lahir | Satu-satunya idempotensi yang bertahan ketika sinyal putus di tengah kirim |
| drift sebagai sumber tampilan | Layar tidak pernah menunggu jaringan |
| Angka server dan tertunda terpisah | Petugas tahu apa yang belum sampai |
| Undo = kejadian balik | Kejadian di server tidak pernah dihapus |
| Satu SyncWorker | Dua pengirim paralel membingungkan status |
| Snapshot publik dari job | Lonjakan jemaah tidak boleh menyentuh basis data |
| Laman publik Blade, dasbor Flutter | Bundel Flutter Web terlalu berat untuk sinyal buruk; dasbor butuh satu kode dengan aplikasi HP |
| PostGIS | Pemeriksaan bersambung, jarak, dan GeoJSON asli |
| Dua tabel zona | Dua konsep yang kebetulan senama (docs/16) |
| AI lewat antrean + batas biaya | Kegagalan AI tidak boleh menghentikan modul lain |
| Tidak ada DELETE data induk | Salah pencet di keramaian harus bisa dipulihkan |

## Integrasi eksternal
WhatsApp Business Cloud API · Claude API (server saja) · Firebase Cloud Messaging · Google reCAPTCHA (login web) · penyedia tile peta (diakses klien; T-07) · portal parkir dan poskes lama selama transisi (T-05).

## Rute di luar kontrak
`GET /`, `GET /peta`, dan laman Tanya SmartHaul (belum ada, docs/03 G-07) di `routes/web.php`, serta `/up`. Tidak ada rute web lain.
