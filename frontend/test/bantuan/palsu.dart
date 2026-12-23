import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smarthaul/app/theme/theme.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/db/acuan_dao.dart';
import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/core/errors/galat_api.dart';
import 'package:smarthaul/core/sync/sync_worker.dart';
import 'package:smarthaul/features/sync/data/repositori_status_sync.dart';
import 'package:smarthaul/features/sync/domain/item_antrean.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

/// Sandi demo publik dari backend DemoSeeder (bukan rahasia produksi);
/// dipakai tes integrasi agar kredensial uji terpusat satu tempat.
const sandiDemo = 'rahasia-demo-lokal';

class MockSyncWorker extends Mock implements SyncWorker;

/// Sesi tanpa penyimpanan aman/jaringan; skenario disuntik lewat konstruktor.
class SesiPalsu extends Sesi {
  new({this.awal, this.hasilMasuk, this.galatMasuk});

  final Pengguna? awal;
  final Pengguna? hasilMasuk;
  final GalatApi? galatMasuk;
  int jumlahMasuk = 0;
  bool keluarDipanggil = false;

  @override
  Future<Pengguna?> build() async => awal;

  @override
  Future<void> masuk({
    required String login,
    required String password,
    String? captcha,
  }) async {
    jumlahMasuk++;
    state = const AsyncLoading();
    if (galatMasuk != null) {
      state = AsyncError(galatMasuk!, StackTrace.current);
      return;
    }
    state = AsyncData(hasilMasuk);
  }

  @override
  Future<void> keluar() async {
    keluarDipanggil = true;
    state = const AsyncData(null);
  }
}

class RepositoriPalsu implements RepositoriStatusSync {
  new(this.items);

  final List<ItemAntrean> items;

  @override
  bool get punyaAntreanLokal => true;

  @override
  Stream<List<ItemAntrean>> pantauAntrean() => Stream.value(items);
}

Pengguna penggunaContoh({
  Peran peran = Peran.petugas,
  List<Modul>? modul,
  String? organisasiId,
}) {
  return Pengguna(
    id: 'u-1',
    nama: 'Budi Santoso',
    username: 'budi',
    peran: peran,
    modul: modul,
    organisasiId: organisasiId,
    aktif: true,
  );
}

KantongParkir kantongContoh({
  String id = 'kp-1',
  String kode = 'KP-01',
  bool aktif = true,
  int terisiTotal = 50,
}) {
  return KantongParkir(
    id: id,
    haulId: 'haul-1',
    kode: kode,
    nama: 'Kantong $kode',
    zonaStikerId: 'zs-merah',
    kapasitas: KantongParkirKapasitas(bus: 120, r4: 400, r2: 900),
    terisi: KantongParkirKapasitas(bus: 10, r4: 30, r2: terisiTotal - 40),
    aktif: aktif,
  );
}

List<ZonaStiker> stikerContoh() => [
      ZonaStiker(
        id: 'zs-merah',
        haulId: 'haul-1',
        warna: ZonaStikerWarnaEnum.merah,
        nama: 'Merah',
      ),
      ZonaStiker(
        id: 'zs-biru',
        haulId: 'haul-1',
        warna: ZonaStikerWarnaEnum.biru,
        nama: 'Biru',
      ),
      ZonaStiker(
        id: 'zs-kuning',
        haulId: 'haul-1',
        warna: ZonaStikerWarnaEnum.kuning,
        nama: 'Kuning',
      ),
    ];

Haul haulContoh({Fase? fase = Fase.kedatangan}) {
  return Haul(
    id: 'haul-1',
    ke: 23,
    nama: 'Haul ke-23',
    status: HaulStatusEnum.aktif,
    faseAktif: fase,
  );
}

/// Mengisi acuan lokal seperti hasil pull (docs/07) tanpa jaringan.
Future<void> seedParkir(
  AppDatabase db, {
  Haul? haul,
  List<KantongParkir>? kantong,
  List<ZonaStiker>? stiker,
}) async {
  final h = haul ?? haulContoh();
  final kini = DateTime.now().toUtc().toIso8601String();
  BarisAcuan baris(String id, Map<String, dynamic> json) => BarisAcuan(
        id: id,
        payload: jsonEncode(json),
        updatedAt: kini,
      );
  await db.acuanDao.gantiKoleksi('haul', [baris(h.id, h.toJson())]);
  await db.acuanDao.gantiKoleksi('kantong_parkir', [
    for (final k in kantong ?? [kantongContoh()]) baris(k.id, k.toJson()),
  ]);
  await db.acuanDao.gantiKoleksi('zona_stiker', [
    for (final s in stiker ?? stikerContoh()) baris(s.id, s.toJson()),
  ]);
}

/// Halaman uji ditaruh di [lokasi]; rute lain jadi penanda teks.
Widget bungkusRute(
  Widget halaman, {
  List<Override> overrides = const [],
  String lokasi = '/',
}) {
  Widget penanda(String path) => Scaffold(body: Text('TUJUAN $path'));
  final router = GoRouter(
    initialLocation: lokasi,
    routes: [
      for (final path in [
        '/',
        '/masuk',
        '/status-sinkronisasi',
        '/modul',
        '/modul/:slug',
      ])
        GoRoute(
          path: path,
          builder: (_, _) => path == lokasi
              ? halaman
              : (path == '/' ? const Scaffold(body: Text('BERANDA')) : penanda(path)),
        ),
    ],
  );
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp.router(
      routerConfig: router,
      theme: tema(Brightness.light),
      debugShowCheckedModeBanner: false,
    ),
  );
}
