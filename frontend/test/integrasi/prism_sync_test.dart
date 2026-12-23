import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

import '../bantuan/palsu.dart';

/// Wiring klien↔kontrak terhadap Prism (mock OpenAPI): memastikan encode
/// request & decode response cocok kontrak, tanpa memverifikasi semantik
/// backend (itu tugas sync_integrasi_test.dart). Docs/13.
void main() {
  final url = Platform.environment['SMARTHAUL_URL'];
  final nyata = Platform.environment['SMARTHAUL_BACKEND_NYATA'] == '1';
  final skip = (url == null || nyata)
      ? 'Butuh SMARTHAUL_URL tanpa SMARTHAUL_BACKEND_NYATA (Prism mock)'
      : null;

  group('Sync prism wiring', () {
    late Dio dio;
    late SyncApi api;

    setUp(() async {
      // flutter_test memasang HttpOverrides mock yang memaksa semua soket
      // balas 400; tes integrasi ini butuh jaringan nyata ke Prism.
      HttpOverrides.global = null;
      dio = Dio(
        BaseOptions(
          baseUrl: url!,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {'X-Client': 'aplikasi'},
        ),
      );
      final login = await AuthApi(dio).authLoginPost(
        loginRequest: LoginRequest(
          login: 'parkir1',
          password: sandiDemo,
          perangkat: 'perangkat-prism',
        ),
      );
      final token = login.data!.token;
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (o, h) {
            o.headers['Authorization'] = 'Bearer $token';
            o.headers['X-Perangkat-Id'] = 'perangkat-prism';
            h.next(o);
          },
        ),
      );
      api = SyncApi(dio);
    });

    tearDown(() => dio.close());

    test('login → token ter-decode', () async {
      // setUp sudah login; token non-kosong membuktikan decode LoginResponse.
      final respons = await AuthApi(dio).authLoginPost(
        loginRequest: LoginRequest(
          login: 'parkir1',
          password: sandiDemo,
          perangkat: 'perangkat-prism',
        ),
      );
      expect(respons.data!.token, isNotEmpty);
      expect(respons.data!.pengguna.username, isNotEmpty);
    }, skip: skip);

    test('pull → SyncPullResponse ter-decode', () async {
      final respons = await api.syncPullGet(
        sejak: DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      );
      expect(respons.data, isA<SyncPullResponse>());
    }, skip: skip);

    test('push 25 item → SyncPushResponse ter-decode', () async {
      final kini = DateTime.utc(2027, 9, 1, 8);
      // Kontrak menuntut format uuid untuk client_uuid & target_id.
      String uuid(int i) =>
          '00000000-0000-4000-8000-${i.toString().padLeft(12, '0')}';
      final respons = await api.syncPushPost(
        syncPushRequest: SyncPushRequest(
          perangkatId: 'perangkat-prism',
          item: [
            for (var i = 0; i < 25; i++)
              SyncPushRequestItemInner(
                clientUuid: uuid(i),
                jenis: SyncPushRequestItemInnerJenisEnum.mutasiParkir,
                targetId: uuid(1000),
                payload: MutasiParkirInput(
                  arah: MutasiParkirInputArahEnum.masuk,
                  jenis: JenisKendaraan.r4,
                  jumlah: 1,
                  clientUuid: uuid(i),
                  waktu: kini,
                ).toJson().cast<String, Object>(),
                waktu: kini,
              ),
          ],
        ),
      );
      expect(respons.data, isA<SyncPushResponse>());
      expect(respons.data!.hasil, isNotNull);
    }, skip: skip);
  });
}
