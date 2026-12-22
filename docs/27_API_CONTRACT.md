# 27 — API_CONTRACT

Aturan memakai kontrak di kedua sisi. Endpoint dan payload **tidak** ada di sini: `kontrak/openapi.yaml` **v0.1.4** (pin: `docs/_MANIFEST.json` → `split.contract_version`). Error, auth, glosarium, konvensi: `kontrak/KONTRAK.md`.

## Presedensi
Kontrak menang. Respons yang gagal di Spectator = bug backend. Klien yang mengandaikan hal di luar kontrak = bug frontend. Prism adalah wujud kontrak; bila backend nyata berbeda dari Prism, laporkan sebagai bug backend.

## Alur perubahan kontrak
1. Tulis diff `openapi.yaml` + `x-asal`, bukan kode; lint.
2. Konfirmasi pengguna → naikkan `info.version` → PR kontrak digabung.
3. Perbarui pin di manifest dan versi di dokumen ini.
4. Backend: implementasi + uji kontrak. Frontend: regen `packages/api_client` + sesuaikan Repository.
5. `validate_terpadu.py` hijau.

Kompatibilitas: aplikasi yang sudah terpasang tidak ikut berubah. Menambah nilai enum di respons bisa merusak klien lama; model klien wajib punya cabang "tak dikenal".

## Galat per item sync (v0.1.4, diputuskan pengguna 2026-12-22)
`SyncPushResponse.hasil[].error` memuat `code`, `message`, dan `details` langsung (`IsiError`), sesuai yang sudah dikirim backend. Respons galat biasa tetap memakai amplop `Error`. Klien memakai dua pembaca kecil yang berujung ke satu model galat.

## Selisih terbuka (2026-12-22)
| Kode | Selisih | Penyelesaian |
|---|---|---|
| G-03 | Enum `jenis`: kontrak `kunjungan`, backend `kunjungan_kesehatan` | Perbaiki backend; kontrak tetap |
| G-04 | Enum `jenis`: `kondisi_fasilitas` ditolak backend | Lengkapi backend; kontrak tetap |
| G-11 | 9 ungkapan OpenAPI 3.1 di dokumen 3.0.3; sudah ada sejak v0.1.2 karena Spectator menolak pola 3.0 | SELESAI di v0.1.4 (2026-12-22): dokumen pindah penuh ke 3.1.0 — terbukti dengan Spectator (devizzent/cebe-php-openapi 1.1.6) dan codegen Dart (openapi-generator 7.14.0) |
| G-01 | 22 operasi belum berkode | Implementasi di P1; kontrak tetap |

## Kewajiban per sisi
| Backend | Frontend |
|---|---|
| Tiap operasi berkode punya uji kontrak | Regen klien hanya setelah versi naik |
| Tidak mengirim field di luar schema | Tidak menyunting `packages/api_client` |
| Field sensitif dihilangkan, bukan `null` | Tidak mengandalkan field sensitif hadir |
| Arti `code` yang ada tidak pernah diubah | Logika memakai `code`, bukan `message` |
| Mendukung klien versi minor sebelumnya | Mengirim `X-Client` dan `X-Perangkat-Id` |
