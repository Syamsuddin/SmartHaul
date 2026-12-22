# KONTRAK — Aturan Keterkaitan Backend ↔ Frontend SmartHaul

Rumah tunggal keterkaitan backend dan frontend dalam blueprint terpadu. Payload/endpoint hidup di `openapi.yaml` (machine-readable, 97 operasi dengan `x-asal` ke Peta Rancangan v3); file ini memuat ATURAN yang tidak muat di YAML. Dokumen lain merujuk ke sini, tidak menyalin.

## Presedensi
KONTRAK MENANG. BE tak sesuai kontrak = bug BE. FE berasumsi di luar kontrak = bug FE.
Selisih ditemukan → berhenti, lapor, gerbang manusia (selaras aturan emas INDEX).
Path yang tidak ada di `openapi.yaml` TIDAK ADA: menambahkannya = perubahan Peta Rancangan (Mode Pembaruan), bukan keputusan sesi coding.

## Versi
SemVer di `info.version` (sekarang `0.1.4`). Additive (field/endpoint baru opsional) = minor. Breaking = major + gerbang manusia.
Blueprint mem-pin satu versi di `docs/_MANIFEST.json` → `split.contract_version`; skew dicek `python3 scripts/validate_terpadu.py`.

## Gerbang perubahan
1. Usulan perubahan ditulis sebagai diff `openapi.yaml` (bukan kode), dengan `x-asal` tiap path baru.
2. Konfirmasi manusia → bump versi → commit kontrak.
3. Regenerasi KEDUA sisi: BE sesuaikan implementasi + uji kontrak; FE regen client/types.
4. `python3 scripts/validate_terpadu.py` hijau sebelum lanjut.

## Glosarium bersama
Istilah yang dipakai kedua sisi; docs/04 merujuk ke sini.

| Istilah | Makna | Jangan dicampur dengan |
|---|---|---|
| Haul | Satu periode penyelenggaraan (= `pelaksanaan` di mHaul). Punya `fase_aktif`. | — |
| Zona koordinasi | Wilayah koordinasi radio Tim Induk (ZONA 1…ZONA AIR); menaungi posko. Lingkup koordinator. | Zona stiker |
| Zona stiker | Warna stiker kendaraan (biru/merah/kuning) yang menentukan rute dan KP; berubah per haul sesuai edaran resmi. | Zona koordinasi |
| Posko / subposko | Pos koordinasi Tim Induk dan pos turunannya (struktur mHaul). | Posko kesehatan, kantong parkir |
| Organisasi | Pihak luar Tim Induk: mitra (Polres, Dishub, Dinkes) atau kontingen relawan daerah lain. | Zona koordinasi |
| Persimpangan (P) | Titik sambung jalur utama; sebagian `gerbang_wilayah`. | — |
| Jalur (J) | Ruas fisik antara dua P; arah tidak melekat pada J. | Rute |
| Rute | Urutan J per fase × zona stiker, dimuat dari rencana resmi (`dasar_resmi`). SmartHaul tidak membuat rute. | Jalur |
| Kantong parkir (KP) | Area parkir dengan kapasitas Bus/R4/R2, milik satu zona stiker. | Posko |
| Fase | `kedatangan` atau `kepulangan`; ditetapkan admin di `haul.fase_aktif`. | — |
| Mutasi | Kejadian bertanda (+/−, jenis, waktu, `client_uuid`); stok/terisi selalu turunan, tidak pernah ditimpa. | — |
| Laporan | Kejadian lapangan (anak hilang, barang hilang, medis, insiden, kemacetan) dengan siklus `baru → ditugaskan → ditangani → selesai`. | Rekap |
| Rekap | Agregat untuk pelaporan (per zona koordinasi/posko/organisasi). | Laporan |
| Snapshot publik | JSON ber-cache untuk jemaah, kolom tampilan saja. | `/peta` (internal, ber-token) |

## Format error
Envelope baku: schema `Error` di `openapi.yaml` (`{ "error": { "code", "message", "details?" } }`). Pengecualian: item `ditolak` di `/sync/push` memuat isinya langsung (schema `IsiError`), karena sudah berada di dalam field `error`. `message` dalam Bahasa Indonesia, aman ditampilkan ke pengguna; detail teknis hanya di log BE.

| `code` | HTTP | Arti | `details` |
|---|---|---|---|
| `validasi` | 422 | Field tidak valid | `{field: [pesan]}` |
| `tidak_sah` | 401 | Token tidak ada/kedaluwarsa | — |
| `di_luar_lingkup` | 403 | Peran benar, lingkup salah (zona/organisasi/modul) | `{butuh: "koordinator zona X"}` |
| `tidak_ditemukan` | 404 | — | — |
| `status_tidak_sesuai` | 409 | Transisi status tidak diizinkan (mis. kartu untuk relawan `calon`) | `{status_sekarang}` |
| `duplikat` | 200 di sync, 409 di endpoint langsung | `client_uuid` sudah pernah diterima | `{server_id}` |
| `rute_tidak_bersambung` | 422 | P akhir ruas n ≠ P awal ruas n+1 | `{putus_setelah_urutan}` |
| `kapasitas_terlampaui` | 422 | Mutasi keluar melebihi terisi, atau stok negatif | `{terisi_sekarang}` |
| `terlalu_sering` | 429 | Rate limit | `{coba_lagi_detik}` |
| `ai_tidak_tersedia` | 503 | Layanan AI mati / batas biaya harian tercapai | `{alasan}` |
| `data_historis_kurang` | 409 | Prediksi diminta tanpa data ≥ 1 haul | — |
| `internal` | 500; di sync: per item | Gangguan server, bukan kesalahan isian. Klien mengirim ulang | — |
| `fase_tidak_aktif` | 409 | Mutasi parkir pada fase yang bukan `fase_aktif` | `{fase_aktif}` |

## Autentikasi & otorisasi
- Bearer token Laravel Sanctum, diterbitkan `/auth/login`, satu token per perangkat (`perangkat`), kedaluwarsa 30 hari, dicabut di `/auth/logout`.
- Captcha wajib pada login dari dasbor web (header `X-Client: web`); aplikasi petugas tanpa captcha tetapi throttle lebih ketat.
- Peran: `admin` (Tim Induk, semua) · `koordinator` (lingkup `zona_koordinasi_id`, atau `organisasi_id` untuk mitra) · `petugas` (hanya `modul[]`) · `relawan` (miliknya). Jemaah tanpa token hanya `/publik/*` dan webhook.
- **Penegakan = milik backend** (docs/05 + Policy). Frontend hanya mengatur visibilitas menu.
- Field sensitif (`nik`, `alamat`, `tanggal_lahir`, `pelapor_hp`, `data_anak`) **tidak dikirim** (bukan `null`) kepada peran yang tidak berhak; FE tidak boleh mengandalkan kehadirannya.
- Webhook WA: tanpa token, tetapi tanda tangan `X-Hub-Signature-256` diverifikasi dengan `WA_APP_SECRET`.

## Konvensi payload
- Penamaan field: **snake_case**, Bahasa Indonesia (`zona_stiker_id`, `porsi_salur`).
- Id: UUID v4; untuk entitas yang lahir offline, **FE yang membuat UUID** dan mengirimnya sebagai `client_uuid`; BE menyimpan dan menjadikannya kunci idempotensi.
- Datetime: ISO-8601 ber-offset, WITA (`2027-12-02T18:15:00+08:00`). Date-only: `YYYY-MM-DD`.
- Geometri: GeoJSON `[lng, lat]` (bukan lat,lng). FE menampilkan dengan konversi di satu tempat.
- Paginasi: `page` / `per_page` (maks 200) + `meta.total`; daftar kecil (zona, KP, haul) tidak dipaginasi.
- Boolean `aktif` menggantikan DELETE: tidak ada endpoint hapus untuk data induk.
- Idempotensi: setiap endpoint bertanda "idempoten per client_uuid" mengembalikan 201 pada pertama kali dan 200 + `duplikat` pada ulangan, dengan body yang sama.
- Snapshot publik membawa `Cache-Control: public, max-age=30, s-maxage=60`; FE publik tidak menambah parameter cache-busting.

## Perintah
| Tujuan | Perintah |
|---|---|
| Lint kontrak | `npx @redocly/cli@1 lint kontrak/openapi.yaml` |
| Mock server FE | `npx @stoplight/prism-cli@5 mock kontrak/openapi.yaml -p 4010` |
| Codegen FE (Dart) | `openapi-generator-cli generate -i kontrak/openapi.yaml -g dart-dio -o frontend/packages/api_client --additional-properties=pubName=smarthaul_api,serializationLibrary=json_serializable` |
| Verifikasi BE | `cd backend && php artisan test --filter=Kontrak` (Spectator memvalidasi respons terhadap `../kontrak/openapi.yaml`) |
| Fuzzing BE (opsional) | `schemathesis run kontrak/openapi.yaml --base-url http://localhost:8000/api/v1 -H "Authorization: Bearer $TOKEN"` |
| Validasi kontrak ↔ blueprint ↔ rute backend | `python3 scripts/validate_terpadu.py` (dari root repo) |
