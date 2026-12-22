# 12 — PROJECT_STRUCTURE

Konvensi Laravel standar; penyimpangan ditulis di sini. Bahasa identifier: Inggris untuk kerangka Laravel (Controller, Action, Job), Bahasa Indonesia untuk nama domain (`KantongParkir`, `catatMutasi`), kolom DB snake_case Indonesia (docs/07).

```
backend/
  app/
    Actions/<Modul>/<KataKerjaObjek>.php      # satu use-case per kelas: Parkir/CatatMutasiParkir.php, Relawan/VerifikasiRelawan.php
    Http/Controllers/Api/V1/<Modul>Controller.php
    Http/Requests/<Modul>/<Aksi>Request.php
    Http/Resources/<Entitas>Resource.php        # + Publik/SnapshotResource.php (kolom tampilan)
    Http/Middleware/Lingkup.php
    Models/<Entitas>.php                        # scope dalamLingkup(), cast geometri
    Policies/<Entitas>Policy.php
    Jobs/<KataKerja>.php                        # SusunDrafAi, BangunSnapshotPublik, HapusDataAnak…
    Services/{Claude,WhatsApp,Fcm}/{Client,Fake}.php + Contracts/
    Support/Kejadian.php                        # idempotensi client_uuid + proyeksi
    Console/Commands/{PublikSnapshot,ProyeksiHitungUlang,PrivasiHapusDataAnak}.php
  config/{ai,wa,snapshot}.php
  database/migrations/  seeders/{TimIndukSeeder,DemoSeeder}.php  seeders/data -> ../../data (symlink)
  resources/views/publik/{landing,peta}.blade.php   # satu-satunya Blade
  public/vendor/leaflet/                           # aset lokal
  routes/{api.php,web.php}
  tests/Feature/<Fitur>Test.php  tests/Feature/KontrakTest.php  tests/Feature/AntiBocorTest.php
  tests/Unit/Proyeksi/*.php  tests/k6/snapshot.js
  deploy/deploy.sh
```

## Aturan penempatan
- Logika bisnis **hanya** di `Actions/` (dan `Support/Kejadian`); Controller ≤ 15 baris per method; Model tanpa logika selain scope/cast/relasi.
- Semua endpoint kejadian (mutasi, produksi, kunjungan, kondisi, laporan, checkin) lewat `Support\Kejadian::catat(string $tabel, string $clientUuid, Closure $simpan)`.
- Resource publik berada di namespace `Http\Resources\Publik`; test AntiBocor memindai folder ini.
- Nama test = nama fitur Peta Rancangan: `ParkirTest`, `LaporanTest`, `RuteTest`, `RelawanTest`, `SyncTest`, `SnapshotTest`, `AiTest`.
- Kelas yang memanggil layanan luar hanya di `Services/`; di tempat lain injeksi lewat interface.
