# 02 — SCOPE

## In-scope (MVP)
- 97 rute `../kontrak/openapi.yaml` v0.1.0 — tidak lebih (Peta Rancangan v3 = plafon).
- 34 tabel docs/07, seeder dari `../data/` (10 zona koordinasi, 400 posko, 164 subposko, 74 penginapan).
- Landing publik Blade ringan + Leaflet yang membaca `/publik/snapshot` (satu-satunya UI di paket ini).
- Job antrean: draf AI pesan WA, ringkasan AI, prediksi, snapshot publik, push FCM, penghapusan data anak, notifikasi ambang stok.
- Uji kontrak Spectator, feature test anti-kebocoran, uji beban k6 untuk snapshot.

## Out-of-scope (eksplisit)
- Donasi/pembayaran online; keuangan & akuntansi panitia.
- Pelacakan GPS jemaah perorangan; pencatatan pelat nomor.
- Analitik CCTV/video (hanya tautan ke cctv.banjarkab.go.id).
- Rekam medis perorangan (hanya agregat per jam).
- Penentuan rute oleh sistem (rute = keputusan Polres/Dishub yang dimuat admin). Usulan pengalihan otomatis: tidak.
- Registrasi relawan mandiri publik; pendaftaran lewat koordinator.
- Multi-bahasa, live streaming, dasbor Blade (dasbor = paket frontend).
- Endpoint DELETE untuk data induk (pakai `aktif=false`).

## Asumsi & batasan
- Haul ke-23 ≈ 2 Desember 2027 [ASUMSI]; domain & sertifikat dari Tim Induk.
- Data `../data/` sah dipakai untuk pengembangan/demo; pemakaian produksi atas izin Tim Induk (sudah ada penugasan resmi).
- Portal parkir & poskes lama membaca snapshot SmartHaul selama transisi [TERBUKA].
- Nama tiga pelaksanaan lama (id 2, 3, 4) → `haul.ke` [ISI:].
