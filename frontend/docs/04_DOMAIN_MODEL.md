# 04 — DOMAIN_MODEL

Istilah domain bersama (haul, zona koordinasi vs zona stiker, posko/subposko, organisasi, P/J/rute, KP, fase, mutasi, laporan vs rekap, snapshot) **hanya** di `../kontrak/KONTRAK.md` § Glosarium. Skema fisik bukan milik paket ini (docs/07 = stub).

## Istilah khusus frontend
| Istilah | Makna |
|---|---|
| Kejadian lokal (`LocalEvent`) | Baris di tabel drift `antrean_kejadian`: `client_uuid` (dibuat saat baris dibuat), `jenis`, `target_id`, `payload`, `waktu`, `status` (antre/terkirim/duplikat/ditolak), `kode_error`, `percobaan`. |
| SyncWorker | Satu proses yang mengirim `antrean_kejadian` berstatus antre ke `/sync/push` (batch ≤ 500), menandai hasil per item, lalu `/sync/pull?sejak=` untuk data acuan. |
| Angka tertunda | Penjumlahan kejadian lokal berstatus antre untuk satu objek (mis. +12 r4 di KP-07); ditampilkan terpisah dari angka server, tidak pernah digabung menjadi satu angka tanpa label. |
| Lingkup tampilan | Menu & aksi yang ditampilkan berdasarkan `pengguna.peran`, `modul[]`, `zona_koordinasi_id`/`organisasi_id` dari `/me`; bukan penegakan hak. |
| Data acuan | Tabel drift hasil `/sync/pull`: haul, penugasan, KP, zona stiker, barang, dapur, posko, subposko, posko kesehatan, fasilitas, jalur, laporan saya, pengumuman. |
| Grid pencatat | Komponen tombol jenis kendaraan × zona stiker (+ kolom tanpa stiker) dengan langkah +1 (Bus, R4) dan +5 (R2, dapat diatur). |

## Entitas lokal & relasi
`antrean_kejadian` berdiri sendiri (merujuk `target_id` ke data acuan). Data acuan disalin 1:1 dari payload kontrak lewat model codegen; tidak ada relasi tambahan di klien selain indeks untuk tampilan.
