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

## F-10 Publik — uji beban (`tests/k6/snapshot.js`)

> Diterima pada B2: `/publik/snapshot` ber-cache + anti-kebocoran.
> Diterima pada B6: landing Blade `GET /` dan `GET /peta`, anggaran 200 KB **diukur** (`LandingTest`).
> Diterima pada B7: chatbot publik `POST /publik/chat` — batas laju 10/menit/IP, 503
> `ai_tidak_tersedia` saat AI mati atau kuota harian habis, dan konteks yang terbukti
> hanya berisi snapshot + FAQ (`ChatTest`, `AntiBocorTest`).
> **Sisa, satu butir:** uji beban k6 — skripnya ada di `tests/k6/snapshot.js`, tetapi
> **belum pernah dijalankan**: k6 tidak terpasang di lingkungan ini dan tidak dapat diunduh
> (proxy menolak GitHub releases dengan 403). Ambang `origin hits ≤ 4` juga hanya bermakna di
> penggelaran nyata yang punya reverse proxy; diukur terhadap server lokal, setiap jawaban terhitung
> sebagai origin hit. Jalankan dari mesin ber-k6 terhadap VPS sebelum butir ini boleh dicentang.
- `k6 run tests/k6/snapshot.js` → p95 < 100 ms, origin hits ≤ 4 dalam 2 menit.
- **Verifikasi:** `k6 run tests/k6/snapshot.js` dari mesin ber-k6 terhadap penggelaran nyata.
