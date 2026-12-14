# 03 — ROADMAP

Satu rilis untuk Haul ke-23; pengerjaan internal per vertical slice (DB → service → endpoint → uji kontrak), masing-masing bisa didemokan lewat Prism/Flutter. Fitur: docs/01.

| Fase | Status | Tujuan demoable | Fitur tercakup |
|---|---|---|---|
| B1 — Fondasi | **selesai** 2026-12-14 | Login Sanctum, peran & lingkup, seeder 638 titik Tim Induk tampil di `/peta`; `/sync/pull` mengembalikan data acuan | F-16, F-17 (pull) |
| B2 — Kejadian offline | **selesai** 2026-12-14 | `/sync/push` 500 item idempoten; mutasi KP menghitung terisi; snapshot publik ber-cache menampilkan KP per stiker | F-17 (push), F-03, F-10 (snapshot) |
| B3 — Laporan & relawan | **selesai** 2026-12-14 | Laporan baru→selesai dengan SLA terukur; relawan calon→aktif, kartu PDF, check-in QR | F-06, F-01 |
| B4 — Lalu lintas resmi | **selesai** 2026-12-14 | Zona stiker, persimpangan, jalur, rute bersambung, kondisi jalur; snapshot memuat rute per stiker | F-05 |
| B5 — Layanan & logistik | belum | Logistik+ambang, dapur, kesehatan agregat, penginapan, kebersihan, dasbor, rekap xlsx, pengumuman+FCM | F-02, F-04, F-07, F-08, F-09, F-11, F-18 |
| B6 — Landing publik | belum | Blade: intro, hero, kartu fasilitas, peta Leaflet dari snapshot, tautan CCTV; uji beban k6 | F-10 (UI) |
| B7 — AI | belum | Webhook WA→draf→verifikasi; ringkasan; prediksi dari data_historis; chatbot publik; batas biaya | F-12, F-13, F-14, F-15 |
| B8 — Uji lapangan | belum | Uji coba di kegiatan kecil (September 2027), perbaikan, pembekuan kontrak 1.0.0 | semua |

## Catatan B1 (2026-12-14)
Terkirim: migrasi 38 tabel + PostGIS, seeder Tim Induk (10 zona koordinasi, 400 posko, 164 subposko,
74 penginapan), seeder demo, login Sanctum + throttle + lockout ber-audit, `/me`, `/logout`,
`/sync/pull`, `/peta`, penegakan lingkup per peran, envelope error kontrak, 49 tes hijau.

Belum tuntas dari fitur yang disentuh (tetap aktif di docs/23):
- F-16: endpoint CRUD `/posko`, `/subposko`, `/zona-koordinasi`, `/organisasi`, `/pengguna`, `/wilayah` (B5).
- F-17: ~~`/sync/push` dan idempotensi kejadian~~ → tuntas pada B2.

## Catatan B2 (2026-12-14)
Terkirim: `POST /sync/push` (batch ≤ 500, idempoten per `client_uuid`, satu item gagal tidak
menjatuhkan batch, penolakan tercatat di `sync_penolakan`), CRUD kantong parkir + `POST
/kantong-parkir/{id}/mutasi` dengan proyeksi terisi dari kejadian, `GET /rekap-kendaraan`
per zona stiker/KP/jam, `GET /publik/snapshot` ber-cache dengan job berkala 30 detik.
84 tes hijau (naik dari 50).

Koreksi dokumen: kriteria F-17 semula mengandaikan klien mengirim `fase`; kontrak
`MutasiParkirInput` tidak punya field itu, jadi server yang mencap fase dari haul aktif.
F-17 diarsipkan ke `docs/_archive/23-F-17-sinkronisasi.md`.

Belum tuntas dari fitur yang disentuh:
- F-10: landing Blade (B6), uji beban k6 (B6), chatbot publik (B7).
- Jenis kejadian selain `mutasi_parkir` pada `/sync/push` ditolak dengan jelas sampai
  modulnya dikerjakan (laporan & checkin di B3, logistik/dapur/kesehatan/kebersihan di B4-B5).

## Catatan B3 (2026-12-14)
Terkirim: CRUD relawan dengan NIK terenkripsi + `nik_hash` ber-pepper, impor CSV per baris,
verifikasi `calon → aktif/ditolak`, kartu PDF ber-QR `qr_token`, dokumen KTP/pas foto dari disk
privat ber-log audit, penugasan, `POST /checkin` idempoten, CRUD laporan dengan status hanya-maju,
`POST /laporan/{id}/tugaskan`, retensi `data_anak` terjadwal harian, serta jenis kejadian `laporan`
dan `checkin` pada `/sync/push`. 123 tes hijau (naik dari 84). F-01 diarsipkan ke
`docs/_archive/23-F-01-relawan.md`.

Koreksi dokumen:
- Kriteria F-01 butir ketiga semula menguji peran **petugas** membaca `/relawan`, padahal matriks
  docs/05 memberi petugas tanda ✗ pada baris data relawan. Perannya diganti ke `relawan` (melihat
  dirinya sendiri) yang memang boleh membaca tanpa berhak atas data pribadi; petugas diuji 403.

Belum tuntas dari fitur yang disentuh:
- F-06: seluruh jalur WA/AI (webhook bertanda tangan, draf AI, `jadikan-laporan`) tetap di B7.
- Kontrak: `Relawan.jenis_kelamin` dan `Relawan.golongan_darah` memakai `enum` + `nullable: true`.
  Di OpenAPI 3.0 `nullable` hanya melonggarkan `type`, sehingga null tak pernah lolos daftar enum —
  field itu praktis tidak bisa bernilai null bagi klien mana pun. Sementara ini keduanya
  DIHILANGKAN saat kosong. Perbaikan kontrak (menambahkan null ke enum) = gerbang manusia + bump versi.

## Catatan B4 (2026-12-14)
Terkirim: CRUD zona stiker, persimpangan, dan jalur; `POST /jalur/{id}/kondisi` append-only dan
idempoten dengan `kondisi_terakhir` sebagai proyeksi; `PUT /rute/{id}/jalur` yang menolak rantai
tidak bersambung beserta `putus_setelah_urutan`; snapshot publik memuat rute yang sedang berlaku
sebagai satu LineString per rute, serta jenis kejadian `kondisi_jalur` pada `/sync/push`.
138 tes hijau (naik dari 123). F-05 diarsipkan ke `docs/_archive/23-F-05-lalu-lintas.md`.

Keputusan desain yang perlu diingat:
- Geometri rute digabung di PHP, bukan dengan `ST_LineMerge`. Fungsi itu menyambung berdasarkan
  kedekatan titik dan boleh membalik arah hasilnya, padahal di sini urutan dan arah justru yang
  bermakna: rute kepulangan adalah ruas yang sama dengan kedatangan, dibaca terbalik.
- Hanya rute yang masih berlaku yang masuk snapshot. Rute kedaluwarsa yang tetap terpampang adalah
  penyesatan, bukan arsip.
