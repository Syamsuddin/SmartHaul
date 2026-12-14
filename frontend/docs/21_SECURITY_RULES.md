# 21 — SECURITY_RULES

Penegakan hak akses & data pribadi di server: `backend/docs/21`. Auth: `../kontrak/KONTRAK.md`.

## Penyimpanan di perangkat
- Token Sanctum: `flutter_secure_storage` (Keystore/Keychain); dihapus saat logout.
- Basis data drift: SQLCipher, kunci acak per instalasi di secure storage; berisi nama relawan, laporan, `pelapor_hp` → wajib terenkripsi.
- Foto KTP/pas foto: tidak pernah disimpan; ditampilkan dari endpoint dokumen ke memori lalu dibuang; tidak masuk galeri; screenshot pada layar dokumen dicegah (`FLAG_SECURE`) [ASUMSI Android].
- Foto laporan: dikompres lalu dihapus dari cache setelah terkirim.
- Logout dengan antrean tersisa: konfirmasi + tampilkan jumlah; setelah setuju, DB lokal dihapus.

## Jaringan
- HTTPS saja; `API_BASE` http hanya flavor dev; certificate pinning [TERBUKA] pasca-MVP.
- Interceptor menambahkan `X-Client` (`web`/`android`/`ios`), `X-Perangkat-Id`; tidak pernah mengirim NIK/HP di query string.
- Tidak ada log jaringan berisi body di build rilis.

## UI
- Field sensitif hanya dirender bila ada; tidak disalin ke clipboard otomatis.
- Aksi irreversibel (terbitkan publik, nonaktifkan, batalkan penugasan) lewat `DialogKonfirmasi` yang menyebut objeknya.
- Sesi kedaluwarsa online → layar masuk; tidak ada bypass peran di klien (menu dari `/me` saja).

## Rilis
Keystore/sertifikat dipegang Tim Induk; `--obfuscate --split-debug-info` pada build rilis; dependency diaudit `flutter pub outdated` sebelum rilis.
