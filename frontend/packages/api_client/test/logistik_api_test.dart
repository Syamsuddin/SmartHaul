import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for LogistikApi
void main() {
  final instance = SmarthaulApi().getLogistikApi();

  group(LogistikApi, () {
    // Barang, ambang, stok turunan
    //
    //Future<BarangGet200Response> barangGet({ String haulId, String organisasiId, String q, int page, int perPage }) async
    test('test barangGet', () async {
      // TODO
    });

    // Ubah barang / ambang / nonaktifkan
    //
    //Future<Barang> barangIdPatch(String id, BarangInput barangInput) async
    test('test barangIdPatch', () async {
      // TODO
    });

    // Tambah barang
    //
    //Future<Barang> barangPost(BarangInput barangInput) async
    test('test barangPost', () async {
      // TODO
    });

    // Riwayat masuk/keluar
    //
    //Future<MutasiLogistikGet200Response> mutasiLogistikGet({ String barangId, int page, int perPage }) async
    test('test mutasiLogistikGet', () async {
      // TODO
    });

    // Catat barang masuk/keluar (idempoten per client_uuid)
    //
    //Future<MutasiLogistik> mutasiLogistikPost(MutasiLogistikInput mutasiLogistikInput) async
    test('test mutasiLogistikPost', () async {
      // TODO
    });

  });
}
