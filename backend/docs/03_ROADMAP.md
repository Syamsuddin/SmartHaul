# 03 — ROADMAP

Satu rilis untuk Haul ke-23; pengerjaan internal per vertical slice (DB → service → endpoint → uji kontrak), masing-masing bisa didemokan lewat Prism/Flutter. Fitur: docs/01.

| Fase | Status | Tujuan demoable | Fitur tercakup |
|---|---|---|---|
| B1 — Fondasi | **selesai** 2026-12-14 | Login Sanctum, peran & lingkup, seeder 638 titik Tim Induk tampil di `/peta`; `/sync/pull` mengembalikan data acuan | F-16, F-17 (pull) |
| B2 — Kejadian offline | **selesai** 2026-12-14 | `/sync/push` 500 item idempoten; mutasi KP menghitung terisi; snapshot publik ber-cache menampilkan KP per stiker | F-17 (push), F-03, F-10 (snapshot) |
| B3 — Laporan & relawan | **selesai** 2026-12-14 | Laporan baru→selesai dengan SLA terukur; relawan calon→aktif, kartu PDF, check-in QR | F-06, F-01 |
| B4 — Lalu lintas resmi | **selesai** 2026-12-14 | Zona stiker, persimpangan, jalur, rute bersambung, kondisi jalur; snapshot memuat rute per stiker | F-05 |
| B5 — Layanan & logistik | **selesai** 2026-12-14 | Logistik+ambang, dapur, kesehatan agregat, penginapan, kebersihan, dasbor, rekap xlsx, pengumuman+FCM | F-02, F-04, F-07, F-08, F-09, F-11, F-18 |
| B6 — Landing publik | **selesai** 2026-12-14 (k6 belum dijalankan) | Blade: intro, hero, kartu fasilitas, peta Leaflet dari snapshot, tautan CCTV; uji beban k6 | F-10 (UI) |
| B7 — AI | **selesai** 2026-12-14 | Webhook WA→draf→verifikasi; ringkasan; prediksi dari data_historis; chatbot publik; batas biaya | F-12, F-13, F-14, F-15 |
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
- F-10: ~~landing Blade (B6)~~, uji beban k6 (B6, masih terbuka), ~~chatbot publik (B7)~~.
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
- ~~F-06: seluruh jalur WA/AI (webhook bertanda tangan, draf AI, `jadikan-laporan`) tetap di B7.~~
  → tuntas pada B7.
- ~~Kontrak: `Relawan.jenis_kelamin` dan `Relawan.golongan_darah` memakai `enum` + `nullable: true`~~
  → diperbaiki di kontrak **v0.1.3** (2026-12-14) atas persetujuan pengguna: null kini tercantum di
  dalam daftar enum, dan kedua field dikirim sebagai null saat kosong, bukan dihilangkan.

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

## Catatan B5a (2026-12-14)
Fase B5 dipecah jadi dua slice agar gerbang per slice tetap bermakna: **B5a layanan** (F-02, F-04,
F-07, F-08, F-09) dan **B5b komando** (F-11, F-18).

Terkirim pada B5a: CRUD barang dengan stok sebagai proyeksi dari mutasi dan notifikasi ambang yang
dikirim SEKALI per turun-lintas; dapur dengan porsi hari ini dihitung dari kejadian; posko kesehatan
dengan kunjungan agregat per jam tanpa satu pun field perorangan; penginapan dengan status yang tampil
di snapshot tanpa nomor kontak pemiliknya; fasilitas kebersihan yang kondisinya boleh diperbarui
relawan sambil meninggalkan riwayat. Jenis kejadian `mutasi_logistik`, `produksi_dapur`, dan
`kunjungan_kesehatan` ditambahkan ke `/sync/push`. Layanan luar pertama (`KirimPush`) dipasang di
balik antarmuka dengan Fake. 172 tes hijau (naik dari 139).

**Cacat 8 jam pada seluruh kolom timestamptz — ditemukan dan diperbaiki di slice ini.**
Laravel menulis datetime sebagai string polos `Y-m-d H:i:s` setelah mengonversinya ke zona aplikasi
(WITA), sedangkan sesi PostgreSQL berjalan di UTC, sehingga string polos itu ditafsirkan sebagai UTC.
Akibatnya kunjungan pukul 10:17 lapangan tersimpan sebagai 10:00 UTC dan terbaca kembali 18:00 WITA.
Tes sebelumnya tidak menangkapnya karena membandingkan nilai yang bolak-balik lewat jalur yang sama,
sehingga galatnya saling meniadakan. Diperbaiki dengan menyamakan zona sesi basis data dengan zona
aplikasi (`config/database.php` → `pgsql.timezone`). **Konsekuensi untuk penggelaran:** basis data
yang sudah pernah menulis timestamptz sebelum perbaikan ini menyimpan baris yang meleset 8 jam;
di lingkungan nyata, baris lama perlu digeser atau data dimuat ulang sebelum dipercaya.

Belum tuntas dari fitur yang disentuh:
- Klausa `dasbor.kesehatan.kunjungan_hari_ini` pada kriteria F-07 menunggu `/dasbor` di B5b.

## Perbaikan temuan review (2026-12-14)
Review otomatis pada PR #4 dan #5 menghasilkan 50 temuan. Enam yang terberat diverifikasi langsung
di kode sebelum disentuh, dan semuanya nyata. Yang diperbaiki pada slice ini, dengan tes regresi
yang dibuktikan GAGAL sebelum perbaikan dan lulus sesudahnya:

**Keamanan dan lingkup**
- `relawan_id === relawan_id` membuat null sama dengan null: akun relawan tak tertaut (seperti
  `relawan1` pada seeder) dianggap "yang ditugaskan" atas setiap laporan yang belum ditugaskan,
  sehingga ia dapat membaca `pelapor_hp` dan `data_anak` serta mengubah status laporan.
- `Laporan::dalamLingkup` dan `Penugasan::dalamLingkup` tidak punya cabang organisasi, sehingga
  koordinator mitra jatuh ke kueri tanpa batas — bukan tanpa akses. Semua scope kini gagal-tertutup.
- Relawan dikembalikan menjadi BACA-SAJA atas dirinya (docs/05 baris 20); swasunting akan membuat
  NIK dan foto KTP terverifikasi bisa diganti tanpa tinjauan koordinator.
- Koordinator tidak lagi bisa menugaskan relawan ke posko di luar zonanya.
- Payload laporan yang ditolak diredaksi sebelum masuk `sync_penolakan`: sebelumnya foto dan
  identitas anak tersimpan di sana, di luar jangkauan retensi.
- FormRequest relawan kini mengotorisasi sebelum mencari NIK, menutup orakel status pendaftaran.

**Idempotensi dan konkurensi**
- Identitas kejadian diambil dari amplop, bukan payload (operator `+` PHP mempertahankan nilai kiri).
- Pemeriksaan fase dan kapasitas pindah ke dalam transaksi berkunci, setelah duplikat disingkirkan.
- Check-in mengunci baris penugasannya sendiri dan mempertahankan jam check-in pertama.
- Verifikasi relawan, perubahan status laporan, dan retensi data anak kini atomik bersama auditnya.
- Irisan tanggal penugasan diterjemahkan jadi 409, bukan 500.

**Kontrak dan ketahanan**
- `haul_id` yang tak dikenal ditolak 422, tidak lagi diam-diam berarti "haul aktif".
- KP nonaktif menolak mutasi lewat REST, seperti jalur `/sync/push`.
- Snapshot: `haul` jadi objek kosong, `jarak_km` dihilangkan saat kosong, pembangunan sinkron
  dijaga kunci, dan ada salinan file sebagai degradasi tanpa Redis (docs/14).
- Satu item cacat pada `/sync/push` tidak lagi menjatuhkan seluruh batch.
- QR kartu ditanam sebagai data URI; dompdf tidak merender SVG sebaris.
- Impor CSV memakai fgetcsv sehingga alamat berbaris banyak tidak terpecah.

195 tes hijau (naik dari 172).

**Belum dikerjakan, menunggu keputusan pengguna:** schema `Error` dipakai juga oleh
`SyncPushResponse.hasil[].error`, sehingga kontrak sebenarnya meminta bentuk bersarang ganda
`hasil[i].error.error.code`. Backend mengirim bentuk polos. Perbaikannya menyentuh kontrak lagi
(gerbang manusia + bump versi), jadi ditahan sampai ada keputusan.

## Perbaikan temuan review ronde 2 (2026-12-14)
Gelombang kedua review (Copilot pada PR #6, CodeRabbit pada PR #4) menambah temuan di luar ronde 1.
Yang diperbaiki, masing-masing dengan tes regresi yang dibuktikan gagal lebih dulu:

- `Support\Kejadian`: `SELECT ... FOR UPDATE` hanya mengunci baris yang dikembalikannya, sehingga dua
  penyisipan serentak dengan `client_uuid` sama sama-sama lolos dan yang kalah menerima 23505.
  Pelanggaran unik pada `client_uuid` kini dijawab `duplikat`, bukan 500.
- `/sync/push`: payload objek kosong kini sah (`present`, bukan `required`); kegagalan menulis jejak
  penolakan tidak lagi menjatuhkan batch; byte NUL dibersihkan sebelum masuk jsonb.
- **Keamanan**: jalur `kondisi_jalur` lewat `/sync/push` kini menegakkan policy `laporKondisi`.
  Sebelumnya petugas bermodul parkir saja dapat menutup jalan lewat antrean offline, padahal
  endpoint langsungnya menolaknya.
- Penolakan `fase_tidak_aktif` kini ikut tercatat di `log_audit`, sebagaimana diminta docs/06 dan docs/14.
- `HitungTerisiKp` mengunci baris KP sebelum menghitung, agar perintah hitung-ulang tidak menyimpan
  total lama di atas total yang baru dikomit mutasi.
- Rute: ruas nonaktif ditolak **422 validasi** dan masa berlaku yang beririsan ditolak **409**, persis
  seperti docs/06 — bukan kode galat yang kebetulan mirip. Baris rute dikunci sebelum pivotnya diganti.
- Sejumlah constraint basis data yang dulu muncul sebagai 500 kini dijawab 422: kode jalur dan kode
  rute yang kembar, ruas yang sama dua kali dalam satu rute, `jalur` berbentuk objek berkunci,
  koordinat berbentuk objek, serta `aktif`/`kp_tujuan` bernilai null pada kolom NOT NULL.
- Ujung ruas yang sudah dipakai rute tidak bisa dipindah: rute tersimpan akan menjadi terputus tanpa
  pernah divalidasi ulang, dan tetap tayang di snapshot.
- Respons `POST /jalur/{id}/kondisi` mengembalikan kejadian yang baru dicatat, bukan kondisi terbaru.
- `proyeksi:hitung-ulang` menolak bagian yang tak dikenal, dan kini benar-benar menghitung ulang stok.

207 tes hijau (naik dari 195).

Satu koreksi atas pekerjaan saya sendiri: tes "payload kosong" versi pertama lulus tanpa perbaikan,
jadi ia tidak membuktikan apa pun. Tesnya diperbaiki agar menguji ALASAN penolakan, bukan sekadar
bahwa item itu ditolak.

## Catatan B5b (2026-12-14)
Terkirim: `GET /dasbor` berlingkup peran dengan `median_menit_ke_tugas` dihitung dari
`ditugaskan_at − dibuat_at` memakai `percentile_cont`; `GET /laporan/rekap` dalam format json dan
xlsx (satu sheet per kelompok, judul kolom berbahasa Indonesia); CRUD pengumuman dengan lingkup baca
per peran; `POST /pengumuman/{id}/terbitkan` sebagai gerbang manusia — sasaran publik admin saja,
dan konfirmasi ulang wajib. 228 tes hijau (naik dari 207). Fase B5 lengkap; F-02/F-04/F-07/F-08/F-09
dan F-11/F-18 diarsipkan.

Keputusan yang perlu diingat:
- **Median, bukan rata-rata**, untuk waktu ke penugasan: satu laporan yang tergeletak semalaman akan
  menarik rata-rata sampai angkanya tak bermakna bagi posko terpadu.
- Push dikirim SESUDAH transaksi penerbitan. Kegagalan FCM tidak boleh membatalkan penerbitan yang
  sudah sah (docs/14 § Degradasi), dan penerbitan yang gagal tidak boleh menyisakan notifikasi yang
  telanjur terkirim.
- `haul` pada dasbor DIHILANGKAN saat tak ada haul aktif: schema Dasbor menunjuk schema Haul yang
  mewajibkan id, ke, nama, dan status, jadi objek kosong justru melanggar kontrak.
- Siapa yang mengonfirmasi penerbitan disimpan di kolom `konfirmasi_oleh`, bukan hanya di log audit.

## Catatan B6 (2026-12-14)
Terkirim: dua laman publik Blade — `GET /` (hero, pengumuman, kartu kantong parkir dengan statusnya,
penginapan, fasilitas, tautan CCTV) dan `GET /peta` (Leaflet membaca `/api/v1/publik/snapshot`).
Keduanya dilayani dari snapshot yang sama dengan API publik, bukan kueri langsung. 236 tes hijau.

Tinjauan CodeRabbit (2026-12-22) menurunkan lima temuan pada slice ini; kelimanya diverifikasi
terhadap kode dan **kelimanya nyata**, dua di antaranya kesalahan terhadap blueprint sendiri:
- **k6 hanya mencapai 200 VU** padahal docs/13 baris 13 menuntut 2.000 VU selama 2 menit —
  selisih sepuluh kali lipat. Skenario diperbaiki; ambang `origin_hits` sengaja TIDAK ikut naik,
  karena justru itu yang dibuktikan: 2.000 jemaah maupun 200 sama-sama hanya boleh menyentuh
  origin empat kali dalam dua menit.
- **k6 tanpa ambang `checks`**, sehingga `check()` yang gagal hanya dicatat dan uji tetap hijau.
  Akibatnya bukan teoretis: laman fallback yang menjawab 200 dengan HTML cepat dan `X-Cache: HIT`
  akan lolos p95, lolos `http_req_failed`, dan lolos `origin_hits` sementara pemeriksaan JSON-nya
  diam-diam gagal — uji beban melaporkan hijau pada server yang tidak melayani snapshot sama sekali.
- **`fitBounds` dijalankan tiap penyegaran**, melempar balik jemaah yang sedang menggeser peta,
  tiap menit, tanpa sebab yang terlihat olehnya. Kini hanya snapshot pertama yang memaskan pandangan.
- **`.kop` tanpa `z-index`** sementara pane Leaflet naik sampai 1000, sehingga peta menutupi tautan
  navigasi begitu laman digulir.
- **Kontras mode gelap di bawah ambang WCAG.** Diverifikasi sendiri, bukan diambil dari bot: tautan
  hijau `#1f6b43` di atas `#111a15` hanya 2,74:1, teks status 2,33:1 dan 3,30:1 — semuanya di bawah
  4,5:1. Hanya latarnya yang semula digelapkan, warna tulisannya tidak. Kini 8,28:1, 7,62:1, dan
  9,20:1. Jemaah membaca laman ini di luar ruangan; kontras rendah di sini bukan soal selera.

Dua temuan arsitektur juga benar. Yang diperbaiki: **job snapshot berkala melewati kunci** yang
dipakai jalur permintaan, karena ia memanggil `__invoke()` langsung — pada mulai-dingin, job dan
permintaan jemaah dapat membangun snapshot bersamaan dan sama-sama memukul PostgreSQL. Job kini
mengambil kunci yang sama. Yang kedua: **peta menyimpan arahan basi** bila penyegaran gagal; kini
lapisannya DIHAPUS setelah tiga kegagalan beruntun, karena rute resmi yang sudah dicabut tetapi
masih terpampang lebih berbahaya daripada peta kosong yang jujur mengaku tidak tahu.

Akibatnya anggaran `/peta` naik dari 162,6 KB menjadi **171,8 KB dari 200 KB** — masih muat, tetapi
sisa ruangnya tinggal 28 KB.

Keputusan dan batasannya:
- **Leaflet dipasang lokal**, diunduh dari registry npm, bukan dari CDN: kriteria melarang skrip
  pihak ketiga selain tile OSM. Konsekuensinya ia ikut terhitung dalam anggaran.
- Anggaran 200 KB **diukur mesin**, bukan diperkirakan: `LandingTest` membaca setiap aset lokal yang
  dirujuk HTML dan menjumlahkan ukurannya. Laman peta kini 162,6 KB dari anggaran 200 KB — muat,
  tetapi tipis, jadi menambah satu pustaka lagi akan melanggarnya.
- CSS ditulis tangan (4,2 KB) karena satu kerangka siap pakai saja sudah melampaui anggaran.
- **Uji beban k6 belum pernah dijalankan.** Skripnya ada dan ambangnya dibuat menggagalkan uji, tetapi
  k6 tidak terpasang di lingkungan ini dan tidak dapat diunduh (proxy menolak GitHub releases, 403).
  Selain itu ambang `origin hits ≤ 4` hanya bermakna di penggelaran yang punya reverse proxy.
  Butir ini tetap terbuka di docs/23, bukan dicentang.

## Catatan B7 (2026-12-14)
Terkirim: webhook Meta `GET/POST /webhook/wa` dengan verifikasi `X-Hub-Signature-256` sebagai
middleware dan batas badan 1 MB, penyimpanan `pesan_wa` idempoten per `wa_msg_id`, job `SusunDrafAi`
yang mengklasifikasi pesan dan menyusun `draf_ai`, balasan otomatis untuk pesan `jenis=tanya` lewat
chatbot yang sama dengan `/publik/chat`, kotak masuk `GET /pesan-wa` dengan nomor tersamar,
`POST /pesan-wa/{id}/jadikan-laporan` ber-kunci baris dan ber-audit, ringkasan AI
(`GET/POST /ai/ringkasan`) berlingkup peran, prediksi statistik (`GET/POST /prediksi`) bermetode
`median_historis`, chatbot publik `POST /publik/chat` berbatas 10/menit/IP, dan gerbang biaya
`BatasBiayaAi` yang mencatat tiap panggilan ke `pemakaian_ai`. 288 tes hijau (naik dari 236).
F-06+F-12 diarsipkan ke `docs/_archive/23-F-06-F-12-laporan-wa.md`; F-13+F-14 ke
`docs/_archive/23-F-13-F-14-ai-komando.md`.

Keputusan rancangan yang perlu dicatat:
- **Angka prediksi tidak pernah datang dari model.** `HitungPrediksi` menghitung median antar-haul
  per objek dengan rentang dari nilai terendah–tertinggi; AI hanya mengisi `penjelasan_ai`, dan
  objek yang tidak ada di hasil hitung dibuang. Bila AI mati, angkanya tetap tersimpan tanpa
  penjelasan. Objek dicocokkan lewat KODE/NAMA, bukan `objek_id`, karena kantong parkir dan dapur
  dibuat ulang tiap haul sehingga id haul lalu tidak pernah sama dengan id haul ini.
- **Satu haul historis diberi rentang ±20%,** bukan rentang selebar nol: satu titik data tidak
  mengandung keterangan apa pun tentang ragam antar-haul, dan rentang nol akan dibaca komando
  sebagai kepastian yang tidak ada.
- **Gerbang biaya dibuat sebagai pembungkus,** bukan pemeriksa yang harus diingat pemanggil:
  gerbang yang bisa dilewati dengan cara lupa bukan gerbang.
- **Balasan WA yang gagal terkirim menyisakan pesan tetap `baru`,** bukan `tanya_dijawab`: bagi
  jemaah pesannya memang belum terjawab, jadi ia harus tetap terlihat di kotak masuk petugas.

Cacat yang ditemukan dan diperbaiki di luar rencana slice:
- **`config/ai.php` membaca baris `.env` kosong sebagai angka nol.** `AI_BIAYA_HARIAN_USD=` tanpa
  nilai — persis seperti di `.env.example` — menghasilkan `(float) '' === 0.0`, yaitu batas biaya
  nol, yang mematikan SELURUH fitur AI tanpa satu pun pesan galat yang menjelaskannya. Terbukti
  nyata: lima tes jatuh karenanya sebelum diperbaiki. Nilai kosong kini dianggap belum disetel,
  sedangkan `0` yang ditulis sengaja tetap dihormati sebagai "AI dimatikan".

Belum tuntas:
- Uji beban k6 (F-10) tetap terbuka — lihat `docs/23_ACCEPTANCE_CRITERIA.md § F-10`.
- Kontrak: `SyncPushResponse.hasil[].error` merujuk schema `Error` yang mewajibkan kunci `error`
  bersarang, sehingga kontrak menuntut `hasil[i].error.error.code` sedangkan backend mengirim
  `{code, message, details}` yang rata. Menunggu keputusan pengguna (gerbang manusia docs/27).

## Catatan remediasi review B1 (2026-12-14)
Lima temuan TINGGI dari review baca-saja slice B1 diperiksa ulang terhadap kode terkini —
peninjau membaca `claude/ci-postgis` yang sudah tertinggal, jadi tiap temuan diverifikasi
sendiri sebelum disentuh. Hasilnya tidak seragam:

- **T1 — penugasan bocor lewat `/sync/pull`: sebagian hidup, diperbaiki.** Cabang koordinator
  organisasi dan gagal-tertutup sudah masuk pada B5b, tetapi **petugas** masih jatuh ke
  `return $q` padahal docs/05 memberinya ✗ pada baris penugasan. Kini gagal-tertutup.
  Yang membuat cacat ini bertahan: `AntiBocorTest` memindai NAMA KUNCI terlarang, dan
  `penugasan` beserta `relawan_nama` tidak memuat satu pun. Tes barunya menghitung BARIS.
- **T2 — DemoSeeder tanpa pagar: hidup, diperbaiki.** `DatabaseSeeder` memanggilnya tanpa
  syarat dan kata sandinya tertulis di repositori publik; satu `db:seed --force` yang salah
  sasaran menyerahkan akun `admin` kepada siapa pun yang pernah membaca repositori ini, dan
  memaksa `fase_aktif` haul yang sedang berjalan. Seeder kini MENOLAK di luar `local` dan
  `testing`, dan pagarnya ada di dalam seeder — bukan di pemanggilnya, karena
  `db:seed --class=DemoSeeder` tidak lewat sana.
- **T3 — token akun nonaktif tetap berlaku: hidup, diperbaiki.** `aktif` hanya diperiksa saat
  login, sehingga token yang telanjur terbit berlaku sampai TTL 30 hari habis, padahal docs/21
  butir 6 menjanjikan pencabutan. Kait `Sanctum::authenticateAccessTokensUsing` kini menolak
  token akun nonaktif; ia MENOLAK, bukan menghapus, supaya pengaktifan kembali tidak memaksa
  seluruh petugas login ulang di tengah haul.
- **T4 — kiriman ganda bersamaan jadi 500: sudah diperbaiki pada PR #9.** `Kejadian::catat`
  menangkap `UniqueConstraintViolationException` dan menjawab `duplikat`. Tidak ada perubahan.
- **T5 — captcha login web hanya dicek terisi: hidup, diperbaiki.** Lihat di bawah.

296 tes hijau (naik dari 288). Tiap perbaikan dibuktikan dengan mencopotnya lebih dulu dan
melihat tesnya jatuh.

### T5 — verifikasi captcha (reCAPTCHA)
Penyedia dipilih pengguna pada 2026-12-14: **reCAPTCHA**. `captcha` kini diverifikasi ke penyedia,
bukan sekadar dicek terisi, lewat `app/Services/Captcha/` dengan Fake sebagai binding bawaan.

Gagal-tertutup di setiap cabang: tanpa `RECAPTCHA_SECRET`, saat jaringan putus, saat Google
menjawab galat, atau saat skor v3 di bawah ambang — jawabannya selalu ditolak. Captcha yang
"lolos karena tidak dapat diperiksa" bukan captcha. Kunci belum diberikan pengguna, jadi di
produksi login web akan DITOLAK sampai `RECAPTCHA_SECRET` disetel; itu memang yang dikehendaki,
bukan dilewatkan diam-diam.

Captcha diperiksa **sebelum** kata sandi: memeriksanya sesudah berarti tiap percobaan bot tetap
membayar satu `Hash::check`, dan selisih waktunya memberi tahu penyerang apakah akunnya ada.

Lubang terakhirnya ditutup dengan batas laju, bukan dengan captcha: header `X-Client` dikendalikan
klien, jadi penyerang selalu bisa menghilangkannya untuk melewati captcha. Yang menyambutnya di
sana adalah batas 3/menit, bukan 5/menit (kontrak/KONTRAK.md baris 60). Keduanya tidak dapat
dihindari sekaligus. docs/21 butir 7 diperbarui agar angkanya tidak lagi tertulis datar 5/menit.

302 tes hijau. Delapan tes captcha dan throttle dibuktikan jatuh lebih dulu dengan mencopot
perbaikannya.

Belum tuntas:
- `RECAPTCHA_SECRET` dan `RECAPTCHA_SITE_KEY` belum diberikan pengguna. Sampai disetel,
  `CAPTCHA_NYATA=false` memakai Fake di lokal/tes, dan login web di produksi ditolak.
