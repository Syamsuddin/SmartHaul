# 00 — EXECUTIVE_SUMMARY

**Masalah.** Haul Abah Guru Sekumpul menghadirkan ± 5,3 juta jemaah (perkiraan terkini, 2026) dan dikoordinasikan lewat kanal terpisah: sistem relawan Tim Induk (mHaul), portal parkir, portal posko kesehatan, dan grup WhatsApp. Di hari H sinyal hampir pasti lumpuh, petugas hanya punya beberapa detik per pencatatan, ketentuan stiker berubah tiap tahun, dan data tahun lalu tidak tersimpan untuk perencanaan.

**Solusi.** Satu sistem dengan tiga bagian yang dirancang bersama:

| Bagian | Wujud | Peran dalam sistem |
|---|---|---|
| Backend | API Laravel + PostgreSQL/PostGIS, landing publik Blade | Satu sumber data, penegak hak akses, pembuat snapshot publik |
| Frontend | Satu kode Flutter: Android/iOS untuk lapangan, web untuk dasbor | Offline-first; mencatat kejadian tanpa menunggu jaringan |
| Kontrak API | `kontrak/openapi.yaml` + `kontrak/KONTRAK.md` | Satu-satunya jembatan; kedua sisi tunduk padanya |

SmartHaul meneruskan mHaul atas tugas Tim Induk Sekumpul: struktur zona koordinasi → posko → subposko, data relawan, kartu identitas, dan rekap diwarisi.

**Metrik sukses.**
- Laporan darurat ditugaskan ≤ 15 menit sejak masuk.
- ≥ 90% kantong parkir melapor tiap 30 menit pada fase kedatangan.
- 0 barang habis tanpa peringatan; ≥ 80% posko aktif di hari H.
- Layar kejadian berfungsi penuh dalam mode pesawat dan tersinkron tanpa duplikasi.
- Rekap Bus/R4/R2 per zona stiker tersedia setelah haul.

**Pengguna.** Admin Tim Induk, koordinator zona/organisasi, petugas modul, relawan, dan jemaah (tanpa akun). Rincian: docs/05_USER_ROLE.md.

**Status (22 Desember 2026).** Backend: 75 dari 97 operasi kontrak sudah berkode. Frontend: belum ada kode. Sisa pekerjaan dan urutannya: docs/03_ROADMAP.md. Batas: docs/02_SCOPE.md. Sasaran: Haul ke-23, ± 2 Desember 2027 [ASUMSI].
