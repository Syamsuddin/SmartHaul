# 04 — DOMAIN_MODEL

Istilah bersama kedua paket (haul, zona koordinasi vs zona stiker, posko/subposko, organisasi, P/J/rute, KP, fase, mutasi, laporan vs rekap, snapshot) **didefinisikan di `../kontrak/KONTRAK.md` § Glosarium** — jangan definisikan ulang di sini. Skema fisik: docs/07.

## Istilah khusus backend
| Istilah | Makna |
|---|---|
| Kejadian (event) | Baris append-only ber-`client_uuid`: mutasi_parkir, mutasi_logistik, produksi_dapur, kunjungan_kesehatan, kondisi_jalur, checkin. Tidak pernah di-update, hanya ditambah atau ditandai `dibatalkan` oleh kejadian baru. |
| Proyeksi | Angka turunan (terisi KP, stok barang, porsi hari ini) yang dihitung dari kejadian; disimpan sebagai cache di kolom `*_cache` + `cache_at`, dapat dihitung ulang kapan saja. |
| Lingkup | Batas data seorang pengguna: `zona_koordinasi_id` (koordinator Tim Induk), `organisasi_id` (mitra/kontingen), `modul[]` (petugas), `relawan_id` (relawan). |
| Snapshot | Dokumen JSON publik hasil job berkala; satu-satunya yang dibaca jemaah. |
| Dasar resmi | Nomor surat/edaran (mis. SE Gubernur Kalsel 100.3.4.1/02507/DISHUB/2026) yang melekat pada rute dan zona stiker. |

## Entitas inti & relasi konseptual
- Haul **1—N** ZonaKoordinasi **1—N** Posko **1—N** Subposko; Penginapan **N—1** ZonaKoordinasi (opsional).
- Haul **1—N** ZonaStiker **1—N** KantongParkir **1—N** MutasiParkir; ZonaStiker **1—N** Rute **N—N** Jalur (via RuteJalur berurutan); Jalur **N—1** Persimpangan (awal, akhir).
- Relawan **1—N** Penugasan **N—1** Posko/Subposko; Relawan **0..1** Pengguna; Relawan **N—1** Organisasi (hanya kontingen luar).
- Laporan **N—1** PesanWa (opsional), **N—1** Relawan (yang ditugaskan), **N—1** Posko (lokasi terdekat).
- Pengguna **N—1** Organisasi | ZonaKoordinasi (lingkup), memiliki `modul[]`.
- Semua kejadian **N—1** Pengguna (pencatat) dan membawa `client_uuid` unik per tabel.
