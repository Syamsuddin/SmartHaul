# 15 — OBSERVABILITY

| Hal | Ketentuan | Keadaan kode |
|---|---|---|
| Log aplikasi | JSON per baris, rotasi harian, simpan 30 hari; field `waktu, level, request_id, pengguna_id, peran, aksi, durasi_ms` | belum (P8) |
| Level | `info` aksi bisnis penting; `warning` penolakan domain & sync; `error` layanan luar & 500 | sebagian |
| Audit | Tabel `log_audit`: akses dokumen relawan, penyimpangan sync, login terkunci, perubahan data induk | ada; bagian data induk menyusul P1 |
| Pelacakan | `X-Request-Id` di log dan respons; klien mengirim `X-Perangkat-Id` | belum (P8) |
| Kesehatan | `/up`; umur snapshot; panjang antrean; job gagal | `/up` ada |
| Biaya AI | Tabel `pemakaian_ai` | ada |
| Log klien | Lokal, 7 hari, tanpa isi payload; dibagikan pengguna dari Status sinkronisasi | P2 |

## Alarm hari H
| Kondisi | Ambang |
|---|---|
| Snapshot basi | > 2 menit |
| Antrean draf AI | > 50 job |
| Job gagal | > 10 per jam |
| p95 `/sync/push` | > 3 detik |
| Biaya AI | > 80% batas harian |
| Penolakan sync | > 5% item dalam 10 menit (tanda fase belum dipindah) |

Kanal alarm: grup WA/Telegram tim IT [ASUMSI].

**Privasi:** NIK, HP, isi pesan WA, dan `data_anak` tidak pernah masuk log, di kedua sisi.
