import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for DapurApi
void main() {
  final instance = SmarthaulApi().getDapurApi();

  group(DapurApi, () {
    // Dapur umum per organisasi
    //
    //Future<DapurGet200Response> dapurGet({ String haulId }) async
    test('test dapurGet', () async {
      // TODO
    });

    // Ubah dapur
    //
    //Future<Dapur> dapurIdPatch(String id, DapurInput dapurInput) async
    test('test dapurIdPatch', () async {
      // TODO
    });

    // Porsi dimasak & disalurkan (idempoten per client_uuid)
    //
    //Future<Dapur> dapurIdProduksiPost(String id, ProduksiDapurInput produksiDapurInput) async
    test('test dapurIdProduksiPost', () async {
      // TODO
    });

    // Tambah dapur
    //
    //Future<Dapur> dapurPost(DapurInput dapurInput) async
    test('test dapurPost', () async {
      // TODO
    });

  });
}
