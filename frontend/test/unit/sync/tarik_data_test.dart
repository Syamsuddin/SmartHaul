import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/core/errors/galat_api.dart';
import 'package:smarthaul/core/sync/tarik_data.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

class MockSyncApi extends Mock implements SyncApi;

void main() {
  late AppDatabase db;
  late MockSyncApi api;
  late TarikData tarik;
  final serverTime = DateTime.utc(2027, 9, 1, 12);

  setUp(() {
    db = AppDatabase(AppDatabase.executorMemori());
    api = MockSyncApi();
    tarik = TarikData(api: api, db: db);
  });

  tearDown(() async {
    await db.close();
  });

  SyncPullResponse contoh({List<SyncPullResponseDihapusInner>? dihapus}) {
    return SyncPullResponse(
      serverTime: serverTime,
      haul: Haul(
        id: 'h1',
        ke: 23,
        nama: 'Haul ke-23',
        status: HaulStatusEnum.aktif,
      ),
      posko: [
        Posko(
          id: 'p1',
          zonaKoordinasiId: 'z1',
          nama: 'Posko 1',
          geom: Point(
            type: PointTypeEnum.point,
            coordinates: [114.858, -3.427],
          ),
          aktif: true,
        ),
      ],
      dihapus: dihapus,
    );
  }

  void stubPull(SyncPullResponse data) {
    when(
      () => api.syncPullGet(
        sejak: any(named: 'sejak'),
        haulId: any(named: 'haulId'),
      ),
    )
        .thenAnswer(
      (_) async => Response(
        requestOptions: RequestOptions(path: '/sync/pull'),
        data: data,
      ),
    );
  }

  test('pull penuh menulis acuan, haul, dan meta dari server_time', () async {
    stubPull(contoh());
    final progres = <(int, int)>[];
    final hasil = await tarik.pull(progres: (s, t) => progres.add((s, t)));
    expect(hasil, serverTime);
    expect(progres.last, (13, 13));
    final posko = await db.acuanDao.bacaKoleksi('posko');
    expect(posko.single.id, 'p1');
    expect(
      (jsonDecode(posko.single.payload) as Map)['nama'],
      'Posko 1',
    );
    final haul = await db.acuanDao.bacaKoleksi('haul');
    expect(haul.single.id, 'h1');
    final meta = await db.metaSyncDao.baca();
    expect(meta.terakhirPullAt, serverTime.toIso8601String());
    expect(meta.haulId, 'h1');
  });

  test('pull kedua memakai sejak = server_time sebelumnya', () async {
    stubPull(contoh());
    await tarik.pull();
    await tarik.pull();
    final sejak = verify(
      () => api.syncPullGet(
        sejak: captureAny(named: 'sejak'),
        haulId: any(named: 'haulId'),
      ),
    ).captured;
    expect(sejak.first, TarikData.epoch);
    expect(sejak.last, serverTime);
  });

  test('entri dihapus dari server ikut dihapus', () async {
    stubPull(contoh());
    await tarik.pull();
    stubPull(
      contoh(dihapus: [
        SyncPullResponseDihapusInner(tabel: 'posko', id: 'p1'),
      ]),
    );
    await tarik.pull();
    expect(await db.acuanDao.bacaKoleksi('posko'), isEmpty);
  });

  test('galat jaringan → GalatApi, meta tidak bergerak', () async {
    when(
      () => api.syncPullGet(
        sejak: any(named: 'sejak'),
        haulId: any(named: 'haulId'),
      ),
    )
        .thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/sync/pull'),
        type: DioExceptionType.connectionError,
      ),
    );
    await expectLater(tarik.pull(), throwsA(isA<GalatApi>()));
    final meta = await db.metaSyncDao.baca();
    expect(meta.terakhirPullAt, isNull);
  });
}
