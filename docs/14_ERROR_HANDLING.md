# 14 — ERROR_HANDLING

Bentuk envelope, daftar `code`, dan status HTTP: `kontrak/KONTRAK.md` § Format error. Di sini: siapa menghasilkan dan bagaimana layar bereaksi.

| `code` / situasi | Backend | Frontend | Antrean lokal |
|---|---|---|---|
| Tanpa jaringan / timeout | — | Kejadian: tanpa dialog, badge naik. Online-only: `ErrorState` "Butuh sinyal" | tetap antre, backoff |
| `tidak_sah` | token hilang, kedaluwarsa, atau akun nonaktif | Online: layar masuk. Offline: lanjut bekerja, tanda "sesi perlu diperbarui" | utuh |
| `di_luar_lingkup` | Policy; dicatat siapa mencoba apa | Tampilkan `message`; sembunyikan aksi | item → ditolak |
| `tidak_ditemukan` | termasuk data di luar lingkup | `ErrorState` tanpa Coba lagi | item → ditolak |
| `validasi` | FormRequest, `details` per field | Pesan di bawah field | item → ditolak, "Buka & koreksi" (laporan) |
| `status_tidak_sesuai`, `fase_tidak_aktif`, `kapasitas_terlampaui`, `rute_tidak_bersambung`, `data_historis_kurang` | `GalatDomain` | Tampilkan `message`; `rute_tidak_bersambung` menyorot ruas; `data_historis_kurang` mengarahkan ke data historis | item → ditolak, "Mengerti" |
| `duplikat` | `Support\Kejadian` | Dianggap sukses | → duplikat (selesai) |
| `terlalu_sering` | throttle | Hitung mundur `coba_lagi_detik` | tetap antre |
| `ai_tidak_tersedia` | batas biaya, timeout, 5xx | `EmptyState` "Fitur AI sementara tidak tersedia; data lain tetap berjalan" | — |
| 500 / tak dikenal | pesan generik; detail hanya di log | `ErrorState` generik | tetap antre |

## Aturan backend
- Tidak ada stack trace, nama tabel, atau SQL di respons. `message` Bahasa Indonesia, layak tampil apa adanya.
- `/sync/push` selalu 200 untuk batch yang sah; tiap item membawa status dan errornya sendiri.
- Penolakan kejadian dicatat di `sync_penolakan`, payload sensitif diredaksi.
- Penurunan anggun: tanpa AI semua endpoint lain normal; tanpa FCM pengumuman tetap terbit; galat layanan luar diulang di job, tidak pernah muncul di respons.

## Aturan frontend
- Teks error berasal dari `message` kontrak atau `core/errors/error_text.dart`; tidak pernah `toString()` exception.
- Keputusan logika memakai `code`, bukan mencocokkan `message`.
- Kejadian lokal tidak pernah dihapus karena error.
- Galat per item sync memakai `IsiError`, bukan amplop `Error` (docs/27).
- Item `ditolak` ber-`code` `internal` **tetap antre** dengan backoff, bukan ditandai ditolak: itu gangguan server, dan catatan petugas tidak boleh berhenti karenanya. Setelah 5 kali, tampilkan peringatan.
