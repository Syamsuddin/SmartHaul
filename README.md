# SmartHaul — paket blueprint (VCBD, mode split)

Sistem penyelenggaraan Haul Abah Guru Sekumpul milik Tim Induk Sekumpul; pengembangan resmi dari mHaul. Dua paket + satu kontrak.

```
smarthaul/
  kontrak/            openapi.yaml (97 operasi, rumah tunggal endpoint) · KONTRAK.md (glosarium, error, auth, payload) · scripts/validate-kontrak.sh
  backend/            Laravel API + PostGIS — CLAUDE.md · INDEX.md · docs/00–25, 27 · scripts/validate.sh
  frontend/           Flutter offline-first — CLAUDE.md · INDEX.md · docs/00–27 (26 = token UI) · scripts/validate.sh
  data/               10 zona koordinasi, 400 posko, 164 subposko, 74 penginapan (dari sistem Tim Induk) → seeder
  _PETA_RANCANGAN.html  Peta Rancangan v3 (plafon: 32 menu, 40 halaman, 97 rute, 34 tabel, 5 peran)
  SINTESIS_MHAUL.md   keputusan sintesis mHaul → SmartHaul (D1–D7)
```

## Cara pakai dengan Claude Code
Buka sesi BARU di `backend/` atau `frontend/` (bukan root), lalu prompt pertama:

> Baca CLAUDE.md lalu INDEX.md. Untuk task "<nama fitur, mis. F-03 Pencatat gerbang KP>", muat hanya dokumen yang ditunjuk INDEX. Kerjakan sebagai vertical slice, lalu jalankan blok verifikasi di docs/23.

Urutan pengerjaan: `backend/docs/03_ROADMAP.md` (B1…B8) dan `frontend/docs/03_ROADMAP.md` (A1…A7). Frontend dapat mulai lebih dulu di atas mock Prism (`kontrak/KONTRAK.md` § Perintah).

## Menjaga konsistensi
- Satu fakta satu rumah: endpoint → `kontrak/openapi.yaml`; tabel → `backend/docs/07`; menu/halaman/token → `frontend/docs/26`; peran → `backend/docs/05`.
- Ubah fakta → perbarui dokumen pemilik + `docs/_MANIFEST.json` (lihat `referenced_by`) → `bash scripts/validate.sh` di paket itu → `bash kontrak/scripts/validate-kontrak.sh` dari root.
- Ubah kontrak → diff `openapi.yaml` dulu, gerbang manusia, bump versi, pin di KEDUA manifest, regen kedua sisi.
- Menu, halaman, rute, tabel di luar Peta Rancangan v3 dilarang ditambah tanpa persetujuan (Mode Pembaruan).

## Status validator (2026-12-14)
backend: 11/11 PASS · frontend: 11/11 PASS · kontrak: 8/8 PASS.
