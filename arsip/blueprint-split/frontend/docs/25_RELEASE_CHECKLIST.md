# 25 — RELEASE_CHECKLIST

Berurutan. Gerbang: docs/22. Perintah: docs/11.

| # | Langkah | Lulus bila |
|---|---|---|
| 1 | `split.contract_version` = `info.version` kontrak; `api_client` regen dari tag kontrak; `bash ../kontrak/scripts/validate-kontrak.sh` | hijau |
| 2 | `flutter analyze`, `flutter test` (unit, widget, golden) | hijau |
| 3 | Integration test offline di emulator + 1 perangkat fisik | 25 kejadian → 25 diterima; kirim ulang → duplikat; 1 ditolak tampil |
| 4 | Uji pembaruan: instal versi sebelumnya, buat antrean offline, perbarui ke build baru | antrean tetap ada dan terkirim |
| 5 | Uji 3 perangkat Android kelas bawah-menengah (RAM 3 GB) + 1 iPhone | dingin → layar kerja ≤ 3 detik; tanpa ANR |
| 6 | Build rilis `--obfuscate --split-debug-info`, flavor prod, `API_BASE` produksi | APK ≤ 40 MB; simbol diarsipkan |
| 7 | Internal testing (Play) / TestFlight ke PIC Tim Induk + 5 koordinator | umpan balik 48 jam tanpa blocker |
| 8 | Rilis bertahap 10% → 50% → 100% (bukan H-3…H+1 kecuali hotfix) | crash-free ≥ 99,5% tiap tahap |
| 9 | Web dasbor: `flutter build web` → unggah ke hosting backend (`/dasbor`) | login admin & dasbor tampil; pencatat offline tidak muncul |
| 10 | Catat rilis: versi, kontrak, perangkat uji, PIC | — |

**Rollback:** hentikan rilis bertahap; versi sebelumnya tetap kompatibel kontrak minor; web: kembalikan build sebelumnya di hosting.
