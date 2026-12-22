# 04 — DOMAIN_MODEL

Istilah yang dipakai kedua sisi (haul, zona koordinasi vs zona stiker, posko/subposko, organisasi, P/J/rute, KP, fase, mutasi, laporan vs rekap, snapshot) didefinisikan **hanya** di `kontrak/KONTRAK.md` § Glosarium. Skema fisik: docs/07.

## Istilah tambahan
| Istilah | Sisi | Makna |
|---|---|---|
| Kejadian | keduanya | Fakta lapangan yang hanya ditambah, tidak pernah diubah: mutasi parkir, mutasi logistik, produksi dapur, kunjungan, kondisi jalur, kondisi fasilitas, laporan, check-in. Dikenali lewat `client_uuid`. |
| Proyeksi | backend | Angka turunan (terisi KP, stok, porsi hari ini) yang dihitung dari kejadian dan boleh dihitung ulang kapan saja. |
| Lingkup | backend | Batas data pengguna: zona koordinasi, organisasi, modul, atau dirinya sendiri. |
| Dasar resmi | backend | Nomor surat/edaran yang melekat pada rute dan zona stiker. |
| Antrean kejadian | frontend | Tabel lokal berisi kejadian yang menunggu kirim, dengan status `antre / terkirim / duplikat / ditolak`. |
| SyncWorker | frontend | Satu-satunya proses pengirim antrean dan penarik data acuan. |
| Angka tertunda | frontend | Jumlah kejadian lokal berstatus antre untuk satu objek; selalu tampil terpisah dari angka server. |
| Data acuan | frontend | Salinan lokal hasil `/sync/pull`. |
| Lingkup tampilan | frontend | Menu dan aksi yang tampil menurut `/me`; bukan penegakan hak. |

## Entitas inti & relasi konseptual
- Haul **1—N** ZonaKoordinasi **1—N** Posko **1—N** Subposko; Penginapan **N—0..1** ZonaKoordinasi.
- Haul **1—N** ZonaStiker **1—N** KantongParkir **1—N** MutasiParkir; ZonaStiker **1—N** Rute **N—N** Jalur (berurutan); Jalur **N—1** Persimpangan (awal dan akhir).
- Relawan **1—N** Penugasan **N—1** Posko/Subposko; Relawan **0..1** Pengguna; Relawan **N—0..1** Organisasi (kontingen luar).
- Laporan **N—0..1** PesanWa, **N—0..1** Relawan yang ditugaskan, **N—0..1** Posko terdekat.
- Pengguna berlingkup **satu** ZonaKoordinasi **atau satu** Organisasi, atau memiliki `modul[]`.
- Setiap Kejadian **N—1** Pengguna (pencatat).
- `antrean_kejadian` di perangkat berpasangan 1—1 dengan baris kejadian di server lewat `client_uuid`.
