import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for SyncApi
void main() {
  final instance = SmarthaulApi().getSyncApi();

  group(SyncApi, () {
    // Perubahan data acuan & penugasan sejak waktu x, untuk lingkup pengguna
    //
    //Future<SyncPullResponse> syncPullGet(DateTime sejak, { String haulId }) async
    test('test syncPullGet', () async {
      // TODO
    });

    // Kirim antrean kejadian offline; tiap item idempoten per client_uuid
    //
    //Future<SyncPushResponse> syncPushPost(SyncPushRequest syncPushRequest) async
    test('test syncPushPost', () async {
      // TODO
    });

  });
}
