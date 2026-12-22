# 25 — RELEASE_CHECKLIST

Berurutan. **Backend selalu lebih dulu daripada aplikasi**: aplikasi baru tidak boleh bertemu backend lama. Gerbang: docs/22. Perintah: docs/11. Skrip deploy belum ada (docs/03 G-09).

## A. Prasyarat
| # | Langkah | Lulus bila |
|---|---|---|
| 1 | CI pada tag rilis | semua job hijau; kedua validator hijau; versi kontrak = pin manifest |
| 2 | Pertanyaan T-06, T-07, T-09 (docs/02) | tertutup, atau fitur terkait dimatikan lewat sakelar |

## B. Backend
| # | Langkah | Lulus bila |
|---|---|---|
| 3 | Staging: deploy tag, migrasi pada salinan data produksi | tanpa galat; `proyeksi:hitung-ulang semua` = angka sebelumnya |
| 4 | Smoke staging | snapshot 638 titik; login tiap peran; push contoh 10 item diterima; PDF kartu **dilihat** dan QR-nya terpindai |
| 5 | Uji beban k6 dari luar server | ambang docs/13 |
| 6 | Backup produksi (basis data + disk privat) | pemulihan ke staging berhasil |
| 7 | Deploy, bukan pada H-3…H+1 | maintenance ≤ 5 menit; pekerja antrean dan penjadwal hidup kembali |
| 8 | Smoke produksi | `/up` 200; umur snapshot < 60 detik; login admin; satu mutasi uji lalu mutasi balik |
| 9 | Pantau 30 menit | tanpa job gagal baru; p95 push < 3 detik |

## C. Aplikasi
| # | Langkah | Lulus bila |
|---|---|---|
| 10 | Uji offline di emulator dan satu perangkat fisik terhadap staging | 25 diterima; kirim ulang → duplikat; 1 ditolak tampil |
| 11 | Uji pembaruan dari versi terpasang dengan antrean offline | antrean utuh dan terkirim |
| 12 | Tiga Android RAM 3 GB + satu iPhone | layar kerja ≤ 3 detik; enkripsi DB aktif |
| 13 | Build rilis | APK ≤ 40 MB; simbol diarsipkan |
| 14 | Uji internal: PIC + 5 koordinator, 48 jam | tanpa penghalang |
| 15 | Rilis bertahap 10% → 50% → 100% | bebas crash ≥ 99,5% tiap tahap |
| 16 | Web dasbor | login captcha nyata berhasil; pencatat offline tidak muncul |

## D. Menjelang hari H
| # | Langkah | Lulus bila |
|---|---|---|
| 17 | Zona stiker dan rute dimuat dari edaran resmi | nomor surat terisi; semua rute bersambung |
| 18 | Semua petugas sudah login di HP masing-masing sebelum H-1 | daftar perangkat lengkap (menghindari kunci throttle) |
| 19 | Latihan pindah fase | mutasi fase baru diterima; fase lama ditolak |

**Catat:** tag, migrasi, versi kontrak, perangkat uji, PIC penyetuju. **Rollback:** docs/22.
