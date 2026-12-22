# 05 — USER_ROLE

Pemilik peran & akses; penegakan di backend (Policy + middleware `lingkup`). Visibilitas menu di paket frontend merujuk ke sini. Auth: `../kontrak/KONTRAK.md` § Autentikasi.

## Peran & lingkup
| Peran | Lingkup | Kolom penentu di `pengguna` |
|---|---|---|
| `admin` | Tim Induk: semua haul, zona, organisasi, modul | — |
| `koordinator` | satu zona koordinasi (Tim Induk) **atau** satu organisasi (mitra/kontingen) | `zona_koordinasi_id` xor `organisasi_id` |
| `petugas` | modul yang ditetapkan; data induk hanya baca | `modul[]` ⊆ {parkir, dapur, kesehatan, logistik, persimpangan} |
| `relawan` | miliknya | `relawan_id` |
| jemaah | tanpa token: `/publik/*` saja | — |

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
