# 09 — STACK

| Lapisan | Teknologi | Versi |
|---|---|---|
| Framework | Flutter / Dart | >= 3.27 / >= 3.6 |
| State | flutter_riverpod + riverpod_generator | ^2.6 |
| Navigasi | go_router | ^14 |
| DB lokal | drift + sqlcipher_flutter_libs (mobile); web: tanpa DB lokal | ^2.22 |
| HTTP & client | dio ^5.7 + `packages/api_client` (openapi-generator dart-dio, json_serializable) | lihat `../kontrak/KONTRAK.md` |
| Peta | flutter_map ^7 + flutter_map_tile_caching (OSM) | — |
| QR | mobile_scanner | ^6 |
| Push | firebase_core, firebase_messaging | ^3, ^15 |
| Penyimpanan aman | flutter_secure_storage | ^9 |
| Konektivitas & latar | connectivity_plus ^6, workmanager ^0.5 (Android), background_fetch (iOS) [ASUMSI] | — |
| Gambar | image (kompres), image_picker | — |
| PDF/berbagi | printing / share_plus untuk kartu dari backend | — |
| Kualitas | flutter_lints, very_good_analysis [ASUMSI], mocktail, golden_toolkit | — |
| Build | fvm, flavors `dev` (Prism) / `staging` / `prod` via `--dart-define` | — |

## Teknologi terlarang (+ alasan)
- **Mengetik path/field API manual atau model JSON tulisan tangan** — Hukum 2 lintas-paket; hanya `api_client` codegen.
- **Menghitung stok/terisi/porsi di klien sebagai kebenaran** — proyeksi milik server.
- **Nilai warna/ukuran/font di luar tabel token docs/26** — anti-drift UI.
- **setState/InheritedWidget untuk state lintas layar; GetX/Provider tambahan** — satu pola state.
- **SharedPreferences untuk token, foto KTP di cache/galeri** — data pribadi.
- **Paket UI pihak ketiga (komponen siap pakai) tanpa docs/22** — token tidak terjaga.
- **Pemanggilan Claude/WhatsApp/FCM admin dari aplikasi** — kunci tidak boleh di klien.
