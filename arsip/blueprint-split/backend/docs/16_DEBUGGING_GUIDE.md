# 16 — DEBUGGING_GUIDE

Lokasi log: docs/15. Perintah: docs/11.

## Gejala → langkah
| Gejala | Langkah |
|---|---|
| Terisi KP / stok tidak masuk akal | `proyeksi:hitung-ulang kp` lalu bandingkan; cek `sync_penolakan`; cari `client_uuid` ganda dengan uuid berbeda (bug FE) |
| Item sync selalu `ditolak fase_tidak_aktif` | Cek `haul.fase_aktif`; admin lupa memindah fase |
| Snapshot publik basi | Horizon hidup? job `BangunSnapshotPublik` gagal? Redis penuh? `publik:snapshot` manual |
| Rute ditolak tidak bersambung padahal benar | Arah `berlawanan` membalik P awal/akhir; cek pasangan di `details.putus_setelah_urutan` |
| Webhook WA tidak masuk | Verifikasi `WA_VERIFY_TOKEN` (GET), `WA_APP_SECRET` (signature); lihat log 403 |
| Draf AI tidak muncul | `pemakaian_ai` melewati batas harian → 503; Horizon failed jobs |
| 403 di data yang "seharusnya terlihat" | Lingkup pengguna (zona vs organisasi) di `pengguna`; scope `dalamLingkup` |
| Kartu PDF kosong/foto hilang | Disk `private` & izin; relawan harus `aktif` dan punya `pas_foto_path` |
| Peta Blade tidak menampilkan titik | `[lng, lat]` tertukar; cek `snapshot.titik.features[0].geometry` |

## ⚠️ Jebakan proyek (landmines)
- **Dua makna "zona"**: `zona_koordinasi` (radio, posko; dari mHaul) vs `zona_stiker` (KP, rute). Jangan pernah membuat kolom `zona_id` tanpa awalan.
- **Data impor Tim Induk**: koordinat dermaga ZONA AIR (zona 14) berulang `-3.31075280,114.77847070` (placeholder); frekuensi tertulis campur koma/titik (`146,570` vs `164.505`); penginapan tanpa zona; subposko id 21/22 dengan `zona_id` NULL. Seeder menandai `keterangan='[VERIFIKASI]'`, bukan menebak.
- **Sistem lama membocorkan `user`/`password` subposko** lewat `/api/peta` publik dan popup server-side. SmartHaul: snapshot lewat `Publik\SnapshotResource`; test AntiBocor wajib hijau sebelum merge.
- **Stok/terisi/porsi adalah proyeksi**: jangan menambah kolom yang ditimpa; bila proyeksi ≠ mutasi, mutasi menang.
- **`client_uuid` dibuat FE** dan UNIQUE per tabel; tanpa itu sinkron ulang menggandakan angka.
- **GeoJSON `[lng, lat]`**; CSV mHaul `latitude,longitude`. Tukar saat seeding.
- **`fase_aktif` ada di `haul`**, bukan di rute. Mutasi pada fase lain → 409 tapi tetap dicatat.
- **WhatsApp Cloud API mengirim ulang** bila tidak dijawab 200 ≈ 20 detik: simpan dulu, proses di antrean; `wa_msg_id` UNIQUE.
- **Claude hanya dari job** dengan batas biaya; `/publik/chat` satu-satunya pemanggilan sinkron (timeout 8 detik).
- **`HapusDataAnak`** harian, 30 hari setelah `selesai_at`, menghapus jsonb + file privat; uji dengan clock palsu.
- **Haul aktif tunggal**: partial unique index; seeder demo harus menonaktifkan haul lama dulu.
