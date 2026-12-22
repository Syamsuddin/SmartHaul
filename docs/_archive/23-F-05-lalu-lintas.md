# Arsip kriteria terima — F-05 Lalu lintas

Diterima pada slice **B4 Lalu lintas resmi** (2026-12-14). Dipindah dari `docs/23_ACCEPTANCE_CRITERIA.md`
sesuai aturan emas #6 INDEX.

Dibuktikan oleh `tests/Feature/RuteTest.php` (11 tes) dan empat tes kontrak lalu lintas di
`tests/Feature/KontrakTest.php`.

---

## F-05 Lalu lintas (`RuteTest`)
- Given J-1 (P1→P2), J-2 (P2→P3), J-3 (P4→P5), When `PUT /rute/{id}/jalur` [J-1 searah, J-2 searah, J-3 searah], Then 422 `rute_tidak_bersambung` `putus_setelah_urutan=2`, tidak ada `rute_jalur` tersimpan.
- Given [J-2 berlawanan (P3→P2), J-1 berlawanan (P2→P1)], Then 200 dan snapshot `rute[].geom` satu LineString dari P3 ke P1.
- Given `POST /jalur/{id}/kondisi` status `ditutup`, Then `GET /jalur` `kondisi_terakhir.status=ditutup` dan snapshot `jalur_ditutup` memuatnya.
- **Verifikasi:** `php artisan test --filter=Rute`.

