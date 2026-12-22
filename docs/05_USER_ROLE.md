# 05 — USER_ROLE

Pemilik peran & hak akses. **Penegakan hanya di backend** (Policy + scope lingkup); frontend hanya mengatur apa yang tampil dan tetap menangani 403. Mekanisme token: `kontrak/KONTRAK.md` § Autentikasi.

## Peran & lingkup
| Peran | Lingkup | Kolom penentu di `pengguna` |
|---|---|---|
| `admin` | Tim Induk: semua haul, zona, organisasi, modul | — |
| `koordinator` | satu zona koordinasi (Tim Induk) **atau** satu organisasi (mitra/kontingen) | `zona_koordinasi_id` xor `organisasi_id` |
| `petugas` | modul yang ditetapkan; data induk hanya baca | `modul[]` ⊆ {parkir, dapur, kesehatan, logistik, persimpangan} |
| `relawan` | miliknya | `relawan_id` |
| jemaah | tanpa token: laman publik dan `/publik/*` saja | — |

## Matriks akses (✓ penuh · L lingkup · B baca · ✗ tidak)
| Kapabilitas | admin | koordinator | petugas | relawan |
|---|---|---|---|---|
| haul, zona koordinasi, zona stiker, persimpangan, jalur, rute, wilayah | ✓ | B | B | B |
| posko, subposko | ✓ | L (zonanya) | B | B |
| organisasi mitra, pengguna | ✓ | L (akun lingkupnya, tanpa menaikkan peran) | ✗ | ✗ |
| relawan: daftar, ubah, verifikasi, impor | ✓ | L | ✗ | B (diri) |
| relawan: dokumen (KTP/pas foto) | ✓ (dicatat) | L (dicatat) | ✗ | ✗ |
| kartu identitas | ✓ | L | ✗ | ✓ (diri) |
| penugasan | ✓ | L | ✗ | B (diri) |
| check-in | ✓ | L | ✗ | ✓ (diri) |
| kantong parkir: data | ✓ | B | B | B |
| kantong parkir: mutasi | ✓ | ✗ | modul parkir | ✗ |
| rekap kendaraan | ✓ | B | ✗ | ✗ |
| barang & mutasi logistik | ✓ | L (organisasinya) | modul logistik | ✗ |
| dapur & produksi | ✓ | L | modul dapur | ✗ |
| posko kesehatan: data / kunjungan | ✓ / ✓ | L / ✗ | B / modul kesehatan | ✗ |
| kondisi jalur | ✓ | ✓ | modul persimpangan | ✓ |
| penginapan | ✓ | L | B | B |
| fasilitas kebersihan: data / kondisi | ✓ / ✓ | L / ✓ | B / ✓ | B / ✓ |
| laporan: buat | ✓ | ✓ | ✓ | ✓ |
| laporan: lihat, ubah status, tugaskan | ✓ | L (lokasi di zonanya atau ditugaskan ke lingkupnya) | B (dibuatnya) | B (dibuat/ditugaskan padanya) |
| pesan WA & jadikan laporan | ✓ | L | ✗ | ✗ |
| pengumuman internal (draf, terbit) | ✓ | L (sasaran lingkupnya) | ✗ | B |
| pengumuman publik (terbit) | ✓ + konfirmasi | ✗ | ✗ | ✗ |
| dasbor, peta, rekap | ✓ | L | peta B | ✗ |
| ringkasan AI | ✓ | L | ✗ | ✗ |
| prediksi, data historis | ✓ | B | ✗ | ✗ |
| sync push/pull | ✓ | ✓ | ✓ | ✓ (pull terbatas lingkup) |
| log audit | B | ✗ | ✗ | ✗ |

Field sensitif (`nik`, `alamat`, `tanggal_lahir`, `golongan_darah`, `pelapor_hp`, `data_anak`) hanya dikirim ke admin dan koordinator lingkup (dan relawan yang ditugaskan untuk `pelapor_hp`/`data_anak`); untuk peran lain field dihilangkan oleh Resource (docs/21).

## Menu per peran (frontend, dari `/me`)
| Peran | Menu tampil | Catatan |
|---|---|---|
| admin | Dasbor komando (Ringkasan, Peta operasi) · Struktur lapangan (Zona koordinasi, Posko & subposko) · Relawan (Daftar, Shift & penugasan, Kartu identitas) · Logistik (Stok, Mutasi) · Parkir (Kantong parkir, Pencatat gerbang) · Dapur (Dapur umum, Produksi & penyaluran) · Lalu lintas (Jaringan J & P, Rute resmi, Zona & stiker, Rekap kendaraan) · Laporan (Daftar, Kotak masuk WA) · Kesehatan (Posko, Kunjungan) · Penginapan · Kebersihan · Pengumuman · Rekap & laporan · Analitik AI (Ringkasan, Prediksi) · Pengaturan (Organisasi mitra, Pengguna, Master wilayah, Periode haul & data historis) | web: sidebar; HP: drawer |
| koordinator | Dasbor zona/organisasi · Relawan (Daftar, Shift & penugasan) · Laporan (Daftar, Kotak masuk WA) · Logistik organisasi · Dapur organisasi · Pengumuman internal · Ringkasan AI | label "zona" atau "organisasi" mengikuti lingkup |
| petugas | Satu modul sesuai `modul[]`: Parkir (Kantong parkir + Pencatat gerbang) / Dapur (Produksi & penyaluran) / Kesehatan (Catat kunjungan) / Logistik (Mutasi) / Persimpangan (Kondisi jalur) · Buat laporan · Status sinkronisasi | bottom bar ≤ 3 tujuan; multi-modul → tab |
| relawan | Tugas saya · Check-in QR · Buat laporan · Pengumuman · Status sinkronisasi | bottom bar 5 |
| jemaah | Info haul · Tanya SmartHaul | laman Blade, bukan Flutter |

Di web, menu pencatat offline tidak ditampilkan (docs/08).

## Aksi yang disembunyikan (bukan dinonaktifkan)
Tombol verifikasi, terbitkan, nonaktifkan, tugaskan, dan unduh dokumen hanya dirender bila peran/lingkup memenuhi matriks di atas; bila backend tetap menjawab 403, tampilkan pesan `message` kontrak tanpa crash.

## Field sensitif di klien
Field yang tidak berhak dilihat **tidak dikirim** (bukan `null`). Model klien memperlakukannya sebagai opsional dan bagian UI hanya dirender bila nilainya ada.
