# 23 — ACCEPTANCE_CRITERIA

Per fitur aktif (fitur yang diterima diarsipkan ke `docs/_archive/23-{fitur}.md`). DoD: docs/24. Semua blok verifikasi juga lolos Spectator (`--filter=Kontrak`).

## F-16 Struktur & akun (`SeederTest`, `AuthTest`, `LingkupTest`)
- Given `db:seed TimIndukSeeder`, When dihitung, Then 10 zona koordinasi, 400 posko, 164 subposko, 74 penginapan; frekuensi `146,570` tersimpan `146.570`; baris placeholder zona 14 berketerangan `[VERIFIKASI]`.
- Given koordinator zona 1, When `GET /posko?zona_koordinasi_id=<zona 6>`, Then daftar kosong (bukan 403), dan `PATCH /posko/{posko zona 6}` → 403 `di_luar_lingkup`.
- Given 10 login gagal/akun, When login ke-11, Then 429 dan `log_audit` berisi `login_terkunci`.
- **Verifikasi:** `php artisan test --filter="Seeder|Auth|Lingkup"`.

## F-17 Sinkronisasi (`SyncTest`)
- Given batch 500 item campuran, When `POST /sync/push` 2× dengan isi sama, Then total baris kejadian = jumlah item unik, respons kedua semua `duplikat` dengan `server_id` sama, waktu < 3 detik.
- Given item `mutasi_parkir` saat `fase_aktif=kepulangan` dengan `fase=kedatangan`, Then item `ditolak` 409 `fase_tidak_aktif`, item lain tetap `diterima`, baris masuk `sync_penolakan`.
- Given relawan, When `GET /sync/pull?sejak=`, Then hanya penugasan & laporan miliknya + data acuan; tanpa relawan lain.
- **Verifikasi:** `php artisan test --filter=Sync`.

## F-03 Kantong parkir (`ParkirTest`, unit `HitungTerisiKp`)
- Given KP kap r4=100, When 60 masuk r4 lalu 10 keluar r4, Then `terisi.r4=50`, `persen_terisi=50`, snapshot `status=tersedia`; When masuk hingga 80, Then `hampir_penuh`; 100 → `penuh`.
- Given keluar r4 melebihi terisi, Then 422 `kapasitas_terlampaui`, terisi tidak berubah, tercatat `log_audit`.
- Given mutasi berstiker kuning di KP zona merah, When `GET /rekap-kendaraan?kelompok=kantong_parkir`, Then baris KP memuat r4 kuning > 0.
- **Verifikasi:** `php artisan test --filter=Parkir`.

## F-05 Lalu lintas (`RuteTest`)
- Given J-1 (P1→P2), J-2 (P2→P3), J-3 (P4→P5), When `PUT /rute/{id}/jalur` [J-1 searah, J-2 searah, J-3 searah], Then 422 `rute_tidak_bersambung` `putus_setelah_urutan=2`, tidak ada `rute_jalur` tersimpan.
- Given [J-2 berlawanan (P3→P2), J-1 berlawanan (P2→P1)], Then 200 dan snapshot `rute[].geom` satu LineString dari P3 ke P1.
- Given `POST /jalur/{id}/kondisi` status `ditutup`, Then `GET /jalur` `kondisi_terakhir.status=ditutup` dan snapshot `jalur_ditutup` memuatnya.
- **Verifikasi:** `php artisan test --filter=Rute`.

## F-06 + F-12 Laporan & WA (`LaporanTest`, `WaTest`)
- Given webhook dengan tanda tangan sah dan `wa_msg_id` X, When dikirim 2×, Then 1 `pesan_wa`; tanda tangan salah → 403 dan 0 baris.
- Given `ClaudeFake` mengembalikan draf anak hilang, When job jalan, Then `status=draf_siap`, `draf_ai.jenis=anak_hilang`; When petugas `jadikan-laporan`, Then laporan `baru`, `pesan_wa.laporan_id` terisi, pesan `dijadikan_laporan`.
- Given laporan `baru`, When `tugaskan` relawan aktif, Then `ditugaskan_at` terisi; `PATCH status=baru` dari `selesai` → 409.
- Given laporan selesai 30 hari lalu dengan `data_anak` dan foto, When `HapusDataAnak` jalan, Then `data_anak=null`, file hilang, `data_anak_dihapus_at` terisi; 29 hari → utuh.
- Given `ClaudeFake` melempar limit, Then pesan tetap `baru`, tidak ada exception ke webhook.
- **Verifikasi:** `php artisan test --filter="Laporan|Wa"`.

## F-01 Relawan (`RelawanTest`)
- Given NIK 16 digit valid, When `POST /relawan`, Then kolom `nik` bytea ≠ plaintext, `nik_hash` unik; NIK sama kedua kali → 422 `validasi.nik`.
- Given relawan `calon`, When `GET /relawan/{id}/kartu` → 409; When diverifikasi `aktif` lalu kartu → 200 PDF berisi QR `qr_token`; When `POST /checkin` dengan QR itu + penugasan aktif → `checkin_at` terisi; kedua kali `client_uuid` sama → `duplikat`.
- Given peran petugas, When `GET /relawan`, Then JSON tanpa kunci `nik`, `alamat`, `tanggal_lahir` (bukan null).
- Given koordinator zona A membuka dokumen relawan zona A, Then 200 + `log_audit(lihat_dokumen)`; zona B → 403.
- **Verifikasi:** `php artisan test --filter=Relawan`.

## F-02 F-04 F-07 F-08 F-09 Layanan (`LogistikTest`, `DapurTest`, `KesehatanTest`, `PenginapanTest`, `KebersihanTest`)
- Logistik: stok 10, ambang 5, keluar 6 → `stok=4`, `di_bawah_ambang=true`, `KirimPush` dipanggil sekali; keluar 6 lagi (stok 4) → 422.
- Dapur: produksi masak 500 salur 300 (2 kejadian) → `porsi_masak_hari_ini=500`, `porsi_salur_hari_ini=300`.
- Kesehatan: kunjungan jam 10:17 → tersimpan `jam=10:00`; `dasbor.kesehatan.kunjungan_hari_ini` bertambah.
- Penginapan `PATCH status=penuh` → snapshot menampilkan `penuh`; kebersihan `PATCH kondisi` oleh relawan → `diperbarui_oleh` terisi, `kondisi_fasilitas` bertambah 1.
- **Verifikasi:** `php artisan test --filter="Logistik|Dapur|Kesehatan|Penginapan|Kebersihan"`.

## F-11 F-18 Komando (`DasborTest`, `PengumumanTest`)
- `GET /dasbor` koordinator zona A hanya menghitung laporan/relawan zona A; `median_menit_ke_tugas` dihitung dari `ditugaskan_at − dibuat_at`.
- `GET /laporan/rekap?format=xlsx` → file `.xlsx` dengan sheet per kelompok; `kelompok=zona_koordinasi` → 10 baris.
- Koordinator menerbitkan sasaran `publik` → 403; admin tanpa `konfirmasi=true` → 422; dengan → `terbit`, `KirimPush` topik `publik`, muncul di snapshot ≤ 60 detik.
- **Verifikasi:** `php artisan test --filter="Dasbor|Pengumuman"`.

## F-10 F-15 Publik (`SnapshotTest`, `AntiBocorTest`, `ChatTest`, k6)
- `GET /publik/snapshot` tanpa token → 200, `Cache-Control` sesuai kontrak, `titik.features` = 638 dari seeder, `kantong_parkir[].status` benar, tidak ada kunci terlarang (AntiBocor).
- `GET /` dan `GET /peta` (Blade) → 200, ukuran HTML+aset lokal ≤ 200 KB (tanpa tile), tidak memuat skrip pihak ketiga selain tile OSM.
- `POST /publik/chat` 11× dalam 1 menit dari IP sama → ke-11 429; `ClaudeFake` mati → 503 `ai_tidak_tersedia`.
- `k6 run tests/k6/snapshot.js` → p95 < 100 ms, origin hits ≤ 4 dalam 2 menit.
- **Verifikasi:** `php artisan test --filter="Snapshot|AntiBocor|Chat"` + k6.

## F-13 F-14 AI komando (`AiTest`, unit `PrediksiStatistik`)
- `POST /ai/ringkasan` → 202; job dengan `ClaudeFake` → `status=selesai`, `rekomendasi[]` ≥ 1; biaya tercatat `pemakaian_ai`; setelah biaya ≥ batas harian → 503.
- `POST /prediksi` tanpa `data_historis` → 409 `data_historis_kurang`; dengan 1 haul (metrik `kp_r4_puncak` per KP) → `prediksi` per objek dengan `rentang_bawah ≤ nilai ≤ rentang_atas`, `metode=median_historis`.
- **Verifikasi:** `php artisan test --filter="Ai|Prediksi"`.
