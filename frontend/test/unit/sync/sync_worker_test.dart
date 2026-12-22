import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/core/sync/sync_worker.dart';
import 'package:smarthaul/core/sync/tarik_data.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

class MockSyncApi extends Mock implements SyncApi;

class MockTarikData extends Mock implements TarikData;

class MockConnectivity extends Mock implements Connectivity;

void main() {
  late AppDatabase db;
  late MockSyncApi api;
  late MockTarikData tarik;
  late MockConnectivity connectivity;
  late StreamController<List<ConnectivityResult>> konektivitas;
  late SyncWorker worker;
  final waktuPull = DateTime.utc(2027, 9, 1, 12);

  setUpAll(() {
    registerFallbackValue(
      SyncPushRequest(perangkatId: 'x', item: const []),
    );
  });

  setUp(() {
    db = AppDatabase(AppDatabase.executorMemori());
    api = MockSyncApi();
    tarik = MockTarikData();
    connectivity = MockConnectivity();
    konektivitas = StreamController<List<ConnectivityResult>>.broadcast();
    when(() => connectivity.onConnectivityChanged)
        .thenAnswer((_) => konektivitas.stream);
    when(() => tarik.pull(progres: any(named: 'progres')))
        .thenAnswer((_) async => waktuPull);
    worker = SyncWorker(
      api: api,
      db: db,
      tarik: tarik,
      connectivity: connectivity,
      perangkatId: () async => 'perangkat-uji',
    );
  });

  tearDown(() async {
    await worker.berhenti();
    await konektivitas.close();
    await db.close();
  });

  Future<void> antre(String uuid, {String jenis = 'mutasi_parkir'}) {
    return db.antreanDao.antre(
      clientUuid: uuid,
      jenis: jenis,
      payloadJson: jsonEncode({'kp': 'K1'}),
      waktu: DateTime.utc(2027, 9, 1, 8),
    );
  }

  void stubPush(List<SyncPushResponseHasilInner> hasil) {
    when(() => api.syncPushPost(syncPushRequest: any(named: 'syncPushRequest')))
        .thenAnswer(
      (_) async => Response(
        requestOptions: RequestOptions(path: '/sync/push'),
        data: SyncPushResponse(hasil: hasil, serverTime: waktuPull),
      ),
    );
  }

  void stubGalat(int status, String code) {
    when(() => api.syncPushPost(syncPushRequest: any(named: 'syncPushRequest')))
        .thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/sync/push'),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(path: '/sync/push'),
          statusCode: status,
          data: {
            'error': {'code': code, 'message': 'pesan $code'},
          },
        ),
      ),
    );
  }

  test('diterima/duplikat/ditolak dipetakan per item, lalu pull delta',
      () async {
    await antre('u1');
    await antre('u2');
    await antre('u3');
    stubPush([
      SyncPushResponseHasilInner(
        clientUuid: 'u1',
        status: SyncPushResponseHasilInnerStatusEnum.diterima,
      ),
      SyncPushResponseHasilInner(
        clientUuid: 'u2',
        status: SyncPushResponseHasilInnerStatusEnum.duplikat,
      ),
      SyncPushResponseHasilInner(
        clientUuid: 'u3',
        status: SyncPushResponseHasilInnerStatusEnum.ditolak,
        error: IsiError(code: 'validasi', message: 'KP wajib dipilih.'),
      ),
    ]);
    await worker.kirimSekarang();
    final baris = {
      for (final b in await db.antreanDao.semua()) b.clientUuid: b,
    };
    expect(baris['u1']!.status, 'terkirim');
    expect(baris['u2']!.status, 'duplikat');
    expect(baris['u3']!.status, 'ditolak');
    expect(baris['u3']!.kodeError, 'validasi');
    expect(baris['u3']!.pesanError, 'KP wajib dipilih.');
    verify(() => tarik.pull(progres: any(named: 'progres'))).called(1);
    final terkirim = verify(
      () => api.syncPushPost(
        syncPushRequest: captureAny(named: 'syncPushRequest'),
      ),
    ).captured.single as SyncPushRequest;
    expect(terkirim.perangkatId, 'perangkat-uji');
    expect(terkirim.item, hasLength(3));
    expect(terkirim.item.first.payload, {'kp': 'K1'});
  });

  test('ditolak internal tetap antre dengan backoff, peringatan setelah 5',
      () async {
    await antre('u1');
    stubPush([
      SyncPushResponseHasilInner(
        clientUuid: 'u1',
        status: SyncPushResponseHasilInnerStatusEnum.ditolak,
        error: IsiError(code: 'internal', message: 'Gangguan server.'),
      ),
    ]);
    for (var i = 0; i < 5; i++) {
      await worker.kirimSekarang();
      // Lepaskan backoff agar percobaan berikutnya bisa jalan di uji.
      await db.customStatement(
        'UPDATE antrean_kejadian SET kirim_berikutnya_at = NULL',
      );
    }
    final b = (await db.antreanDao.semua()).single;
    expect(b.status, 'antre');
    expect(b.percobaan, 5);
    expect(worker.terakhir.peringatanInternal, isTrue);
  });

  test('galat jaringan: semua tetap antre, jeda 10 detik × percobaan',
      () async {
    await antre('u1');
    await antre('u2');
    when(() => api.syncPushPost(syncPushRequest: any(named: 'syncPushRequest')))
        .thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/sync/push'),
        type: DioExceptionType.connectionError,
      ),
    );
    await worker.kirimSekarang();
    final baris = await db.antreanDao.semua();
    for (final b in baris) {
      expect(b.status, 'antre');
      expect(b.percobaan, 1);
      final jeda = DateTime.parse(b.kirimBerikutnyaAt!)
          .difference(DateTime.now().toUtc());
      expect(jeda.inSeconds, closeTo(10, 3));
    }
    verifyNever(() => tarik.pull(progres: any(named: 'progres')));
  });

  test('401: antrean utuh tanpa backoff, sesi perlu diperbarui', () async {
    await antre('u1');
    stubGalat(401, 'tidak_sah');
    await worker.kirimSekarang();
    final b = (await db.antreanDao.semua()).single;
    expect(b.status, 'antre');
    expect(b.percobaan, 0);
    expect(b.kirimBerikutnyaAt, isNull);
    expect(worker.terakhir.sesiPerluDiperbarui, isTrue);
    await worker.sesiDiperbarui();
    expect(worker.terakhir.sesiPerluDiperbarui, isFalse);
  });

  test('backoff maksimum 5 menit', () {
    expect(SyncWorker.backoff(1), const Duration(seconds: 10));
    expect(SyncWorker.backoff(3), const Duration(seconds: 30));
    expect(SyncWorker.backoff(100), const Duration(minutes: 5));
  });

  test('konektivitas kembali memicu kirim', () async {
    await antre('u1');
    stubPush([
      SyncPushResponseHasilInner(
        clientUuid: 'u1',
        status: SyncPushResponseHasilInnerStatusEnum.diterima,
      ),
    ]);
    worker.mulai();
    konektivitas.add([ConnectivityResult.wifi]);
    await Future<void>.delayed(const Duration(milliseconds: 200));
    verify(
      () => api.syncPushPost(syncPushRequest: any(named: 'syncPushRequest')),
    ).called(1);
    expect((await db.antreanDao.semua()).single.status, 'terkirim');
  });

  test('batch maksimum 500 item', () async {
    for (var i = 0; i < 501; i++) {
      await antre('u$i');
    }
    stubPush([]);
    await worker.kirimSekarang();
    final terkirim = verify(
      () => api.syncPushPost(
        syncPushRequest: captureAny(named: 'syncPushRequest'),
      ),
    ).captured.single as SyncPushRequest;
    expect(terkirim.item, hasLength(500));
  });
}
