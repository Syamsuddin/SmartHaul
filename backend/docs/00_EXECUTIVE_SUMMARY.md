# 00 — EXECUTIVE_SUMMARY

**Masalah.** Penyelenggaraan Haul Abah Guru Sekumpul (± 4 juta jemaah; 10 zona koordinasi, 400 posko, 164 subposko, 74 penginapan menurut data sistem lama) dikoordinasikan lewat banyak kanal terpisah: sistem relawan (mHaul/Relawan Sekumpul), portal parkir, portal posko kesehatan, dan grup WhatsApp. Informasi lapangan terlambat, sinyal lumpuh di titik ramai, ketentuan stiker berubah tiap tahun, dan data tahun lalu tidak tersimpan untuk perencanaan.

**Solusi.** SmartHaul backend: API Laravel + PostgreSQL/PostGIS yang menjadi satu sumber data untuk 18 modul (relawan, logistik, parkir, dapur, jalur-persimpangan-rute, laporan kejadian, kesehatan, penginapan, kebersihan, info publik, dasbor, pengumuman, empat fitur AI, struktur Tim Induk, sinkronisasi offline). Pengembangan resmi mHaul atas penugasan Tim Induk: struktur zona koordinasi → posko → subposko, relawan, kartu identitas, dan rekap diwarisi; cacat keamanan sistem lama (endpoint publik membocorkan akun) ditutup sejak desain.

**Nilai / metrik sukses.** Laporan darurat ditugaskan ≤ 15 menit; ≥ 90% KP melapor tiap 30 menit saat kedatangan; 0 barang habis tanpa peringatan; rekap Bus/R4/R2 per zona stiker tersedia pasca-haul; ≥ 80% posko aktif di hari H.

**Pengguna sasaran.** Tim Induk (admin), koordinator zona/organisasi mitra, petugas modul, relawan (lewat paket frontend Flutter), jemaah (landing publik ringan + snapshot).

**Status & cakupan.** Greenfield dengan data impor dari sistem lama (`../data/`). Dua paket (backend ini + frontend) dijembatani `../kontrak/openapi.yaml` v0.1.0. Peta Rancangan v3 adalah plafon: 97 rute, 34 tabel, 5 peran. Fitur: docs/01. Batas: docs/02.
