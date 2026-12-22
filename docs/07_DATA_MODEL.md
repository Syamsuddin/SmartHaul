# 07 — DATA_MODEL

**Sumber kebenaran skema.** PostgreSQL 16 + PostGIS 3.4. Dicocokkan dengan migrasi di `backend/database/migrations/` pada 2026-12-22: 37 tabel bisnis, sama jumlah dan namanya. Bila dokumen ≠ migrasi, migrasi menang → berhenti & lapor. Bentuk payload bukan di sini, melainkan `kontrak/openapi.yaml`.

## Konvensi umum
- PK `id uuid` (default `gen_random_uuid()`; untuk kejadian offline id dibuat FE dan dikirim sebagai `client_uuid` yang juga disimpan).
- `created_at`, `updated_at timestamptz`; tabel ber-`haul_id` untuk data per periode; `aktif boolean default true` menggantikan DELETE pada data induk; `deleted_at` hanya di `laporan` (soft delete).
- Geometri: `geom geometry(Point|LineString|Polygon, 4326)` + indeks GIST; kolom `lat`/`lng` numeric hanya di tabel impor (`posko`, `subposko`, `penginapan`) sebagai cadangan seeding.
- Kejadian: append-only, `client_uuid uuid UNIQUE` per tabel, `pengguna_id`, `waktu timestamptz` (waktu kejadian di perangkat), `created_at` (waktu diterima server).
- Daftar (`modul`, `keahlian`, `cakupan_asal`, `kp_tujuan`) disimpan sebagai `jsonb` default `[]`, bukan array PostgreSQL.
- Enum sebagai `varchar` + CHECK (nilai sesuai schema enum di kontrak).

## Struktur & akun (F-16)
| Tabel | Kolom | Constraint / catatan |
|---|---|---|
| haul | id, ke int, nama, tanggal_puncak date, status (persiapan/aktif/selesai), fase_aktif (kedatangan/kepulangan/null) | UNIQUE ke; tepat satu `status=aktif` (partial unique index) |
| organisasi | id, nama, jenis (mitra/kontingen), kontak_hp, aktif | — |
| zona_koordinasi | id, haul_id→, nomor int, nama, frekuensi_radio, area text, keterangan, id_lama int | UNIQUE (haul_id, nomor); impor: `data/zona.csv` (normalisasi koma→titik pada frekuensi) |
| posko | id, zona_koordinasi_id→, nomor int, nama, geom Point, lat, lng, frekuensi_radio, keterangan, aktif, id_lama int | UNIQUE id_lama (identitas impor); indeks (zona_koordinasi_id, nomor) TIDAK unik — data Tim Induk memuat 9 pasangan (zona, nomor) ganda pada 19 posko; impor `posko.csv` |
| subposko | id, posko_id→, zona_koordinasi_id→ null, nomor, nama, lokasi, geom Point null, lat, lng, frekuensi_radio, lingkup, luar_daerah bool, is_posko_terluar bool, boleh_perempuan bool, ref_kecamatan_id→, ref_desa_kelurahan_id→, kecamatan_manual, kelurahan_manual, ref_wilayah_kode, keterangan, aktif, id_lama | UNIQUE id_lama; ON DELETE posko: RESTRICT (nonaktifkan, bukan hapus); impor `subposko.csv` |
| ref_kecamatan | id, kode, nama | UNIQUE kode |
| ref_desa_kelurahan | id, ref_kecamatan_id→, kode, nama | UNIQUE kode |
| pengguna | id, nama, username, email null, hp, password (hash), peran (admin/koordinator/petugas/relawan), modul jsonb, organisasi_id→ null, zona_koordinasi_id→ null, relawan_id→ null, aktif, last_login_at | UNIQUE username, email; CHECK koordinator: tepat satu dari organisasi_id/zona_koordinasi_id; CHECK petugas: modul tidak kosong |
| log_audit | id, pengguna_id→ null, aksi, entitas, entitas_id uuid, perubahan jsonb, ip inet, created_at | index (entitas, entitas_id), (created_at); juga mencatat akses dokumen relawan dan penyimpangan sync |

## Relawan (F-01)
| Tabel | Kolom | Constraint / catatan |
|---|---|---|
| relawan | id, haul_pertama_id→, pengguna_id→ null, organisasi_id→ null, nama_lengkap, nik bytea (Crypt), nik_hash char(64) (sha256+pepper), tempat_lahir, tanggal_lahir date, jenis_kelamin (L/P), golongan_darah (A/B/AB/O/-), alamat text, hp, pekerjaan, ref_kecamatan_id→, ref_desa_kelurahan_id→, divisi, keahlian jsonb, pas_foto_path, foto_ktp_path, qr_token char(32), status_keanggotaan (calon/aktif/nonaktif/ditolak), persetujuan_at timestamptz, verifikasi_oleh→ pengguna, verifikasi_at, catatan_verifikasi | UNIQUE nik_hash, qr_token; index (nama_lengkap), (status_keanggotaan); foto di disk `private` (docs/21) |
| penugasan | id, relawan_id→, haul_id→, posko_id→ null, subposko_id→ null, peran_lapangan, tugas, shift_mulai, shift_selesai timestamptz, tanggal_mulai, tanggal_selesai date, status (aktif/selesai/dibatalkan), checkin_at, checkin_client_uuid uuid null, checkin_geom Point null, laporan_id→ null | CHECK posko_id or subposko_id; EXCLUDE overlap periode per relawan dengan status aktif (btree_gist) |

## Lalu lintas & parkir (F-03, F-05)
| Tabel | Kolom | Constraint / catatan |
|---|---|---|
| zona_stiker | id, haul_id→, warna (biru/merah/kuning/hijau/putih/lainnya), nama, cakupan_asal jsonb, dasar_resmi | UNIQUE (haul_id, warna) |
| persimpangan | id, kode, nama, geom Point, gerbang_wilayah bool, aktif | UNIQUE kode |
| jalur | id, kode, nama, p_awal_id→ persimpangan, p_akhir_id→ persimpangan, geom LineString, panjang_m int, lajur int, aktif | UNIQUE kode; CHECK p_awal ≠ p_akhir |
| kondisi_jalur | id, jalur_id→, status (lancar/padat/macet/ditutup), catatan, client_uuid, waktu, pengguna_id→ | kejadian; `jalur.kondisi_terakhir` = subquery terbaru |
| rute | id, haul_id→, kode, nama, fase, zona_stiker_id→, dasar_resmi, berlaku_mulai, berlaku_selesai timestamptz, kp_tujuan jsonb (daftar id KP) | UNIQUE (haul_id, kode) |
| rute_jalur | rute_id→, jalur_id→, urutan int, arah (searah/berlawanan) | PK (rute_id, urutan); UNIQUE (rute_id, jalur_id) |
| kantong_parkir | id, haul_id→, kode, nama, zona_stiker_id→, persimpangan_akses_id→ null, geom Polygon null, titik Point, jarak_km numeric, shuttle bool, id_tim_induk, kap_bus, kap_r4, kap_r2 int, terisi_bus, terisi_r4, terisi_r2 int (cache), cache_at, aktif | UNIQUE (haul_id, kode); cache dihitung ulang dari mutasi |
| mutasi_parkir | id, kantong_parkir_id→, arah (masuk/keluar), jenis (bus/r4/r2), jumlah int 1..50, zona_stiker_id→ null (stiker terlihat), fase, client_uuid, waktu, pengguna_id→ | UNIQUE client_uuid; index (kantong_parkir_id, waktu) |

## Logistik, dapur, layanan (F-02, F-04, F-07, F-08, F-09)
| Tabel | Kolom | Constraint / catatan |
|---|---|---|
| barang | id, haul_id→, organisasi_id→ null, nama, kategori, satuan, kebutuhan numeric, ambang_min numeric, stok_cache numeric, cache_at, notifikasi_ambang_at, aktif | UNIQUE (haul_id, organisasi_id, nama) |
| mutasi_logistik | id, barang_id→, arah, jumlah numeric > 0, sumber_donatur, tujuan, client_uuid, waktu, pengguna_id→ | UNIQUE client_uuid |
| dapur | id, haul_id→, organisasi_id→ null, nama, geom Point null, kapasitas_porsi int, jam_buka, aktif | — |
| produksi_dapur | id, dapur_id→, porsi_masak int ≥ 0, porsi_salur int ≥ 0, client_uuid, waktu, pengguna_id→ | UNIQUE client_uuid |
| posko_kesehatan | id, haul_id→, organisasi_id→ null, nama, geom Point, nakes int, ambulans int, id_tim_induk, aktif | — |
| kunjungan_kesehatan | id, posko_kesehatan_id→, jam timestamptz (dibulatkan), jumlah int, kategori_keluhan, dirujuk int, client_uuid, pengguna_id→ | UNIQUE client_uuid; tanpa identitas pasien |
| penginapan | id, haul_id→, zona_koordinasi_id→ null, nama, geom Point, lat, lng, kapasitas int, kategori, kontak, status (tersedia/penuh/tutup), aktif, id_lama | impor `penginapan.csv` |
| fasilitas_kebersihan | id, haul_id→, jenis (toilet/air_wudhu/tps), nama, geom Point, kondisi (baik/perlu_perhatian/rusak/penuh), diperbarui_at, diperbarui_oleh→, aktif | — |
| kondisi_fasilitas | id, fasilitas_id→, kondisi, catatan, client_uuid, waktu, pengguna_id→ | kejadian; `fasilitas.kondisi` = terbaru |

## Laporan & AI (F-06, F-12, F-13, F-14, F-15)
| Tabel | Kolom | Constraint / catatan |
|---|---|---|
| laporan | id, haul_id→, jenis (anak_hilang/barang_hilang/medis/insiden/kemacetan/lainnya), prioritas (darurat/tinggi/normal/rendah), status (baru/ditugaskan/ditangani/selesai/diarsipkan), lokasi_teks, geom Point null, posko_id→ null, deskripsi text, sumber (aplikasi/wa/telepon/langsung), pelapor_nama, pelapor_hp, data_anak jsonb null, data_anak_dihapus_at, foto_path, relawan_id→ null, pesan_wa_id→ null, dibuat_oleh→ pengguna null, client_uuid UNIQUE, dibuat_at, ditugaskan_at, ditangani_at, selesai_at, catatan, deleted_at | index (haul_id, status, prioritas), (dibuat_at); soft delete saja |
| pesan_wa | id, wa_msg_id UNIQUE, dari_hp, nama_profil, isi text, media_path, diterima_at, jenis (laporan/tanya/lainnya), draf_ai jsonb, keyakinan_ai numeric, status (baru/draf_siap/dijadikan_laporan/diarsipkan/tanya_dijawab), laporan_id→ null, balasan text, dibalas_at | `dari_hp` disamarkan di Resource |
| pengumuman | id, haul_id→, judul, isi, sasaran (publik/semua_petugas/zona_koordinasi/organisasi), sasaran_id uuid null, status (draf/terbit/dicabut), terbit_at, pengguna_id→, konfirmasi_oleh→ null | index (status, terbit_at) |
| ringkasan_ai | id, haul_id→, lingkup, lingkup_id, periode_mulai, periode_selesai, isi text, rekomendasi jsonb, status (antre/selesai/gagal), diminta_oleh→, dibuat_at | — |
| prediksi | id, haul_id→, objek, nilai numeric, rentang_bawah, rentang_atas, metode, penjelasan_ai text null, dihitung_at | UNIQUE (haul_id, objek) |
| data_historis | id, haul_id→, metrik, objek_id uuid null, nilai numeric, sumber | UNIQUE (haul_id, metrik, objek_id) |
| pemakaian_ai | id, fitur (draf_wa/ringkasan/prediksi/chat), model, token_masuk, token_keluar, biaya_usd numeric, waktu | index (waktu); batas harian dibaca dari sini |

## Sinkronisasi (F-17)
| Tabel | Kolom | Constraint / catatan |
|---|---|---|
| sync_perangkat | id, perangkat_id text UNIQUE, pengguna_id→, platform, versi_app, terakhir_push_at, terakhir_pull_at, item_ditolak int | untuk `dasbor.sinkron` |
| sync_penolakan | id, perangkat_id, client_uuid, jenis, kode_error, payload jsonb, waktu | audit item `ditolak`; dibersihkan 30 hari (job belum ada, docs/03 G-09) |

## Relasi / FK utama
haul 1—N zona_koordinasi 1—N posko 1—N subposko · haul 1—N zona_stiker 1—N {rute, kantong_parkir} · rute N—N jalur (rute_jalur) · jalur N—1 persimpangan ×2 · relawan 1—N penugasan N—1 posko|subposko · laporan N—1 {pesan_wa, relawan, posko} · semua kejadian N—1 pengguna. ON DELETE: RESTRICT untuk data induk (nonaktifkan), CASCADE hanya rute_jalur→rute dan kondisi_*→induknya.

## Indeks penting
GIST pada semua `geom`/`titik`; UNIQUE `client_uuid` di tiap tabel kejadian; `laporan (haul_id, status, prioritas)`; `mutasi_parkir (kantong_parkir_id, waktu)`; `pemakaian_ai (waktu)`; partial unique `haul (status) WHERE status='aktif'`; `relawan (nik_hash)`.

## Basis data lokal di perangkat (frontend, SQLite terenkripsi)
Bukan bagian dari 37 tabel. Data acuan disalin 1:1 dari payload `SyncPullResponse` memakai model hasil codegen, jadi kolomnya tidak ditulis di sini.

| Tabel lokal | Isi | Aturan |
|---|---|---|
| antrean_kejadian | client_uuid (PK, dibuat bersama baris), jenis, target_id, payload, waktu, status (antre/terkirim/duplikat/ditolak), kode_error, pesan_error, percobaan, kirim_berikutnya_at | Tidak pernah dihapus karena error jaringan atau 401 |
| acuan_* (satu per koleksi pull) | id, payload, updated_at; difilter `haul_id` aktif | Diganti oleh pull; entri `dihapus` dari server ikut dihapus |
| meta_sync | terakhir_pull_at (`server_time` dari server, bukan jam HP), haul_id, perangkat_id | Satu baris |

## Data sensitif
`relawan.nik` (bytea terenkripsi `Crypt`), `nik_hash` (sha256 + pepper `.env`), `pas_foto_path`/`foto_ktp_path` (disk `private`), `relawan.alamat/hp/tanggal_lahir/golongan_darah`, `pengguna.hp/password`, `laporan.pelapor_hp/data_anak/foto_path`, `pesan_wa.dari_hp/isi/media_path`. Aturan akses, masa simpan, dan penghapusan: docs/21.
