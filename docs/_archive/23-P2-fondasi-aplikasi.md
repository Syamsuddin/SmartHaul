# 23 — Arsip kriteria P2 (diterima 2026-12-22, PR #19)

Dipindahkan dari `docs/23_ACCEPTANCE_CRITERIA.md` setelah slice P2 lulus gerbang;
penegaknya kini test suite frontend (`flutter test --name Auth`, 37 tes;
total 169 tes termasuk golden alchemist dan kontrak 97 operasi terhadap fixture Prism).

## P2 — F-16 Masuk & fondasi (frontend, `Auth`)
- Login web menampilkan captcha, HP tidak. 429 → hitung mundur dari `coba_lagi_detik`.
- Setelah login, pull penuh dengan progres; menu per peran sama dengan docs/05 (golden per peran).
- Basis data lokal tidak dapat dibuka tanpa kunci; aplikasi berhenti dengan pesan jelas bila sandi tidak aktif.
- **Verifikasi:** `flutter test --name Auth`.