# 15 — OBSERVABILITY

| Hal | Ketentuan |
|---|---|
| Log aplikasi | JSON (Monolog formatter) ke `storage/logs/laravel-YYYY-MM-DD.log`, field tetap: `waktu, level, request_id, pengguna_id, peran, lingkup, aksi, durasi_ms`; rotasi harian, simpan 30 hari |
| Level | `info` aksi bisnis penting (verifikasi relawan, terbitkan pengumuman, perubahan rute); `warning` penolakan domain & sync; `error` layanan luar & 500 |
| Audit | `log_audit` (docs/07) untuk perubahan data induk, akses dokumen relawan, penyimpangan sync, login gagal beruntun — tidak pernah dihapus selama haul berjalan |
| Metrik (Horizon + endpoint `/up` Laravel) | panjang antrean per job, job gagal, durasi `BangunSnapshotPublik`, umur snapshot (alarm > 120 detik), hit ratio cache snapshot (Nginx), `pemakaian_ai` biaya per jam |
| Alarm hari H | Snapshot basi > 2 menit; antrean `SusunDrafAi` > 50; job gagal > 10/jam; p95 `/sync/push` > 3 detik; biaya AI > 80% batas harian → Telegram/WA ke tim IT [ASUMSI kanal] |
| Pelacakan request | Header `X-Request-Id` diteruskan ke log dan respons; FE mengirim `X-Perangkat-Id` |
| Privasi di log | Tidak pernah menulis NIK, HP, isi pesan WA, atau `data_anak` ke log; gunakan id |

Metrik dasbor Grafana/Prometheus: [TERBUKA] pasca-MVP; MVP memakai Horizon + log + alarm sederhana.
