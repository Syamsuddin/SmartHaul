# 05 — USER_ROLE (visibilitas UI)

Penegakan hak akses = paket backend (`backend/docs/05_USER_ROLE.md`) dan `../kontrak/KONTRAK.md` § Autentikasi. Dokumen ini hanya mengatur **apa yang tampil** di aplikasi; respons 403 tetap harus ditangani (docs/14).

## Menu per peran (dari `/me`)
| Peran | Menu tampil | Catatan |
|---|---|---|
| admin | Dasbor komando (Ringkasan, Peta operasi) · Struktur lapangan (Zona koordinasi, Posko & subposko) · Relawan (Daftar, Shift & penugasan, Kartu identitas) · Logistik (Stok, Mutasi) · Parkir (Kantong parkir, Pencatat gerbang) · Dapur (Dapur umum, Produksi & penyaluran) · Lalu lintas (Jaringan J & P, Rute resmi, Zona & stiker, Rekap kendaraan) · Laporan (Daftar, Kotak masuk WA) · Kesehatan (Posko, Kunjungan) · Penginapan · Kebersihan · Pengumuman · Rekap & laporan · Analitik AI (Ringkasan, Prediksi) · Pengaturan (Organisasi mitra, Pengguna, Master wilayah, Periode haul & data historis) | web: sidebar; HP: drawer |
| koordinator | Dasbor zona/organisasi · Relawan (Daftar, Shift & penugasan) · Laporan (Daftar, Kotak masuk WA) · Logistik organisasi · Dapur organisasi · Pengumuman internal · Ringkasan AI | label "zona" atau "organisasi" mengikuti lingkup |
| petugas | Satu modul sesuai `modul[]`: Parkir (Kantong parkir + Pencatat gerbang) / Dapur (Produksi & penyaluran) / Kesehatan (Catat kunjungan) / Logistik (Mutasi) / Persimpangan (Kondisi jalur) · Buat laporan · Status sinkronisasi | bottom bar ≤ 3 tujuan; multi-modul → tab |
| relawan | Tugas saya · Check-in QR · Buat laporan · Pengumuman · Status sinkronisasi | bottom bar 5 |

## Aksi yang disembunyikan (bukan dinonaktifkan)
Tombol verifikasi, terbitkan, nonaktifkan, tugaskan, dan unduh dokumen hanya dirender bila peran/lingkup memenuhi tabel backend; bila backend tetap menjawab 403, tampilkan pesan `message` kontrak tanpa crash.

## Field sensitif
Model relawan/laporan memperlakukan `nik`, `alamat`, `tanggal_lahir`, `golongan_darah`, `pelapor_hp`, `data_anak` sebagai nullable; bagian UI yang menampilkannya hanya muncul bila nilainya ada.
