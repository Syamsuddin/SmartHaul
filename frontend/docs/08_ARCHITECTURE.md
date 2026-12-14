# 08 — ARCHITECTURE

Pola & lapisan. Stack: docs/09. Struktur folder: docs/12. Kontrak: docs/27.

## Lapisan
`presentation (widgets, pages, Riverpod providers)` → `domain (use-case kecil, model tampilan)` → `data (Repository)` → dua sumber: `drift` (sumber tampilan, selalu) dan `api_client` (codegen; hanya dipanggil SyncWorker dan operasi online-only).

## Tanggung jawab
- **Repository per modul** (`ParkirRepository` …): membaca data acuan dari drift, menulis kejadian ke `antrean_kejadian`, menghitung angka tertunda. Tidak pernah memanggil HTTP langsung untuk kejadian.
- **SyncWorker** (`core/sync/sync_worker.dart`): satu instance (Riverpod `keepAlive`), serialisasi per batch, menandai hasil per item, lalu pull delta; dipicu oleh `connectivity_plus`, timer 2 menit, tombol, dan `workmanager` di latar (Android).
- **Operasi online-only** (Kotak masuk WA, Ringkasan AI, Prediksi, Susun rute, CRUD data induk, kartu PDF, dokumen): Repository memanggil `api_client` langsung dengan timeout 10 detik dan state "butuh sinyal".
- **Auth** (`core/auth`): token di secure storage, interceptor dio menambah `Authorization`, `X-Client`, `X-Perangkat-Id`; 401 saat offline tidak menghapus antrean.
- **Router** (`go_router`): rute per halaman docs/26 dengan guard peran (redirect ke layar kerja default peran); web menyembunyikan rute pencatat offline.
- **Peta** (`core/map`): satu helper `toLatLng(GeoJsonPoint)` dan `toPolyline(LineString)`; lapisan dari `/peta` atau data acuan.

## Keputusan kunci (+ alasan)
| Keputusan | Alasan |
|---|---|
| drift sebagai sumber tampilan, API hanya lewat sync | Layar tidak pernah menunggu jaringan; satu jalur kebenaran lokal |
| `client_uuid` dibuat saat baris dibuat, disimpan di baris | Idempotensi bertahan saat kirim terputus; kontrak mewajibkan |
| Angka server dan angka tertunda ditampilkan terpisah | Petugas tahu apa yang belum sampai; mencegah "angka ajaib" yang berubah setelah sinkron |
| Undo = kejadian balik, bukan hapus | Kejadian append-only di server; audit tetap utuh |
| Satu SyncWorker | Dua pengirim paralel menggandakan kiriman dan membingungkan status |
| Riverpod + feature-first | State lintas layar (antrean, auth, haul aktif) tanpa singleton liar |
| Web online-only | drift/SQLCipher tidak tersedia di web; dasbor selalu bersinyal |

## Integrasi eksternal
API SmartHaul (kontrak) · Prism mock · FCM (topik per peran/lingkup, dikelola backend) · OSM tile (cache 50 MB) · kamera (mobile_scanner, foto laporan) · share sheet (kartu PDF).
