import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul/core/db/antrean_dao.dart';
import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/core/sync/sync_worker.dart';
import 'package:smarthaul/core/sync/tarik_data.dart';
import 'package:smarthaul/features/parkir/data/repositori_parkir.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

import '../bantuan/palsu.dart';

/// Integrasi terhadap backend NYATA (PHP + PostGIS + DemoSeeder), bukan
/// Prism: memverifikasi semantik diterima/duplikat/ditolak (docs/13).
/// Dijalankan di job CI "Integrasi FE↔BE"; dilewati bila env tidak ada.
void main() {
  final url = Platform.environment['SMARTHAUL_URL'];
  final nyata = Platform.environment['SMARTHAUL_BACKEND_NYATA'] == '1';
  final skip = (url == null || !nyata)
      ? 'Butuh SMARTHAUL_URL + SMARTHAUL_BACKEND_NYATA=1 (backend nyata)'
      : null;

  group('Sync integrasi backend nyata', () {
    late Dio dio;
    late AppDatabase db;
    late SyncWorker worker;
    late RepositoriParkir repo;

    setUp(() async {
      // flutter_test memasang HttpOverrides mock yang memaksa semua soket
      // balas 400; tes integrasi ini butuh jaringan nyata ke backend.
      HttpOverrides.global = null;
      dio = Dio(
        BaseOptions(
          baseUrl: url!,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 30),
          sendTimeout: const Duration(seconds: 30),
          headers: {'X-Client': 'aplikasi'},
        ),
      );
      final login = await AuthApi(dio).authLoginPost(
        loginRequest: LoginRequest(
          login: 'parkir1',
          password: sandiDemo,
          perangkat: 'perangkat-integrasi',
        ),
      );
      final token = login.data!.token;
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (o, h) {
            o.headers['Authorization'] = 'Bearer $token';
            o.headers['X-Perangkat-Id'] = 'perangkat-integrasi';
            h.next(o);
          },
        ),
      );
      db = AppDatabase(AppDatabase.executorMemori());
      final api = SyncApi(dio);
      repo = RepositoriParkir(db);
      worker = SyncWorker(
        api: api,
        db: db,
        tarik: TarikData(api: api, db: db),
        connectivity: Connectivity(),
        perangkatId: () async => 'perangkat-integrasi',
      );
    });

    tearDown(() async {
      await worker.berhenti();
      await db.close();
      dio.close();
    });

    Future<KantongParkir> kpAktif() async {
      await worker.pullAwal();
      return (await repo.pantauKantong().first)
          .firstWhere((k) => k.aktif != false);
    }

    test('pull awal membawa acuan KP & haul fase kedatangan', () async {
      final kp = await kpAktif();
      expect(kp.kode, isNotEmpty);
      final haul = await repo.pantauHaul().first;
      expect(haul?.faseAktif, Fase.kedatangan);
      final stiker = await repo.pantauStiker().first;
      expect(stiker, isNotEmpty);
    }, skip: skip);

    test(
        '25 ketukan offline → satu batch → 25 terkirim; '
        'kirim ulang uuid sama → 25 duplikat', () async {
      final kp = await kpAktif();
      final uuids = <String>[];
      for (var i = 0; i < 25; i++) {
        uuids.add(
          await repo.catatMutasi(
            kantongParkirId: kp.id,
            arah: MutasiParkirInputArahEnum.masuk,
            jenis: JenisKendaraan.r4,
            jumlah: 1,
            zonaStikerId: kp.zonaStikerId,
          ),
        );
      }
      // Offline: belum ada jaringan, semua antre.
      expect((await db.antreanDao.hitungPerStatus())['antre'], 25);

      await worker.kirimSekarang();
      expect((await db.antreanDao.hitungPerStatus())['terkirim'], 25);

      // Simulasi force-kill: baris kembali antre dengan uuid sama.
      for (final u in uuids) {
        await db.antreanDao.tandai(u, StatusAntre.antre);
      }
      await worker.kirimSekarang();
      final jumlah = await db.antreanDao.hitungPerStatus();
      expect(jumlah['duplikat'], 25);
      // Tidak ada baris baru: idempoten berdasarkan client_uuid.
      expect(await db.antreanDao.semua(), hasLength(25));
    }, skip: skip);

    test('1 item tidak sah → ditolak dengan pesan; 24 lain terkirim',
        () async {
      final kp = await kpAktif();
      for (var i = 0; i < 24; i++) {
        await repo.catatMutasi(
          kantongParkirId: kp.id,
          arah: MutasiParkirInputArahEnum.masuk,
          jenis: JenisKendaraan.r4,
          jumlah: 1,
          zonaStikerId: kp.zonaStikerId,
        );
      }
      // jumlah 0 di luar 1..50 → ditolak backend, bukan gangguan internal.
      await repo.catatMutasi(
        kantongParkirId: kp.id,
        arah: MutasiParkirInputArahEnum.masuk,
        jenis: JenisKendaraan.r4,
        jumlah: 0,
        zonaStikerId: kp.zonaStikerId,
      );
      await worker.kirimSekarang();
      final jumlah = await db.antreanDao.hitungPerStatus();
      expect(jumlah['terkirim'], 24);
      expect(jumlah['ditolak'], 1);
      final ditolak = (await db.antreanDao.semua())
          .firstWhere((b) => b.status == StatusAntre.ditolak.name);
      expect(ditolak.pesanError, isNotNull);
      expect(ditolak.pesanError, isNotEmpty);
    }, skip: skip);
  });
}
