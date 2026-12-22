import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for PublikApi
void main() {
  final instance = SmarthaulApi().getPublikApi();

  group(PublikApi, () {
    // Chatbot jemaah; rate limit per IP; jawaban hanya dari snapshot & FAQ resmi
    //
    //Future<PublikChatPost200Response> publikChatPost(PublikChatPostRequest publikChatPostRequest) async
    test('test publikChatPost', () async {
      // TODO
    });

    // JSON publik ber-cache 30–60 detik: KP tersedia per zona stiker, rute per stiker, posko/subposko/penginapan/posko kesehatan (kolom tampilan saja), pengumuman terbit
    //
    //Future<SnapshotPublik> publikSnapshotGet() async
    test('test publikSnapshotGet', () async {
      // TODO
    });

  });
}
