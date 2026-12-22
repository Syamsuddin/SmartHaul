# 23 — ACCEPTANCE_CRITERIA

Per fitur aktif (fitur yang diterima diarsipkan ke `docs/_archive/23-{fitur}.md`). DoD: docs/24. Semua blok verifikasi juga lolos Spectator (`--filter=Kontrak`).

## F-16 Struktur & akun (`SeederTest`, `AuthTest`, `LingkupTest`)
- Given `db:seed TimIndukSeeder`, When dihitung, Then 10 zona koordinasi, 400 posko, 164 subposko, 74 penginapan; frekuensi `146,570` tersimpan `146.570`; baris placeholder zona 14 berketerangan `[VERIFIKASI]`.
- Given koordinator zona 1, When `GET /posko?zona_koordinasi_id=<zona 6>`, Then daftar kosong (bukan 403), dan `PATCH /posko/{posko zona 6}` → 403 `di_luar_lingkup`.
- Given 10 login gagal/akun, When login ke-11, Then 429 dan `log_audit` berisi `login_terkunci`.
- **Verifikasi:** `php artisan test --filter="Seeder|Auth|Lingkup"`.

## F-03 Kantong parkir (`ParkirTest`, unit `HitungTerisiKp`)

> Diterima pada B2: data KP, mutasi, proyeksi terisi, rekap. Sisa: tidak ada.
- Given KP kap r4=100, When 60 masuk r4 lalu 10 keluar r4, Then `terisi.r4=50`, `persen_terisi=50`, snapshot `status=tersedia`; When masuk hingga 80, Then `hampir_penuh`; 100 → `penuh`.
- Given keluar r4 melebihi terisi, Then 422 `kapasitas_terlampaui`, terisi tidak berubah, tercatat `log_audit`.
- Given mutasi berstiker kuning di KP zona merah, When `GET /rekap-kendaraan?kelompok=kantong_parkir`, Then baris KP memuat r4 kuning > 0.
- **Verifikasi:** `php artisan test --filter=Parkir`.

## F-06 + F-12 Laporan & WA (`LaporanTest`, `WaTest`)
- Given webhook dengan tanda tangan sah dan `wa_msg_id` X, When dikirim 2×, Then 1 `pesan_wa`; tanda tangan salah → 403 dan 0 baris.
- Given `ClaudeFake` mengembalikan draf anak hilang, When job jalan, Then `status=draf_siap`, `draf_ai.jenis=anak_hilang`; When petugas `jadikan-laporan`, Then laporan `baru`, `pesan_wa.laporan_id` terisi, pesan `dijadikan_laporan`.
- Given laporan `baru`, When `tugaskan` relawan aktif, Then `ditugaskan_at` terisi; `PATCH status=baru` dari `selesai` → 409.
- Given laporan selesai 30 hari lalu dengan `data_anak` dan foto, When `HapusDataAnak` jalan, Then `data_anak=null`, file hilang, `data_anak_dihapus_at` terisi; 29 hari → utuh.
- Given `ClaudeFake` melempar limit, Then pesan tetap `baru`, tidak ada exception ke webhook.
- **Verifikasi:** `php artisan test --filter="Laporan|Wa"`.
- <!-- B3 (2026-12-14): butir `tugaskan` + 409 status mundur dan butir retensi `data_anak` sudah diterima (`tests/Feature/LaporanTest.php`). Sisa pada blok ini seluruhnya jalur WA/AI (F-12) dan dikerjakan di B7: webhook bertanda tangan, draf `ClaudeFake`, `jadikan-laporan`, serta perilaku saat limit AI. -->

## F-10 F-15 Publik (`SnapshotTest`, `AntiBocorTest`, `ChatTest`, k6)

> Diterima pada B2: `/publik/snapshot` ber-cache + anti-kebocoran.
> Diterima pada B6: landing Blade `GET /` dan `GET /peta`, anggaran 200 KB **diukur** (`LandingTest`).
> Sisa: chatbot publik (B7), dan uji beban k6 — skripnya ada di `tests/k6/snapshot.js`, tetapi
> **belum pernah dijalankan**: k6 tidak terpasang di lingkungan ini dan tidak dapat diunduh
> (proxy menolak GitHub releases dengan 403). Ambang `origin hits ≤ 4` juga hanya bermakna di
> penggelaran nyata yang punya reverse proxy; diukur terhadap server lokal, setiap jawaban terhitung
> sebagai origin hit. Jalankan dari mesin ber-k6 terhadap VPS sebelum butir ini boleh dicentang.
- `GET /publik/snapshot` tanpa token → 200, `Cache-Control` sesuai kontrak, `titik.features` = 638 dari seeder, `kantong_parkir[].status` benar, tidak ada kunci terlarang (AntiBocor).
- `GET /` dan `GET /peta` (Blade) → 200, ukuran HTML+aset lokal ≤ 200 KB (tanpa tile), tidak memuat skrip pihak ketiga selain tile OSM.
- `POST /publik/chat` 11× dalam 1 menit dari IP sama → ke-11 429; `ClaudeFake` mati → 503 `ai_tidak_tersedia`.
- `k6 run tests/k6/snapshot.js` → p95 < 100 ms, origin hits ≤ 4 dalam 2 menit.
- **Verifikasi:** `php artisan test --filter="Snapshot|AntiBocor|Chat"` + k6.

## F-13 F-14 AI komando (`AiTest`, unit `PrediksiStatistik`)
- `POST /ai/ringkasan` → 202; job dengan `ClaudeFake` → `status=selesai`, `rekomendasi[]` ≥ 1; biaya tercatat `pemakaian_ai`; setelah biaya ≥ batas harian → 503.
- `POST /prediksi` tanpa `data_historis` → 409 `data_historis_kurang`; dengan 1 haul (metrik `kp_r4_puncak` per KP) → `prediksi` per objek dengan `rentang_bawah ≤ nilai ≤ rentang_atas`, `metode=median_historis`.
- **Verifikasi:** `php artisan test --filter="Ai|Prediksi"`.
