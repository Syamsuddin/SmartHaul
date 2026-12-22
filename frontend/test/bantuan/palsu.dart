import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smarthaul/app/theme/theme.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/errors/galat_api.dart';
import 'package:smarthaul/core/sync/sync_worker.dart';
import 'package:smarthaul/features/sync/data/repositori_status_sync.dart';
import 'package:smarthaul/features/sync/domain/item_antrean.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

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
