import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for LayananApi
void main() {
  final instance = SmarthaulApi().getLayananApi();

  group(LayananApi, () {
    // Toilet, air wudhu, TPS + kondisi
    //
    //Future<FasilitasKebersihanGet200Response> fasilitasKebersihanGet({ String haulId, JenisFasilitas jenis }) async
    test('test fasilitasKebersihanGet', () async {
      // TODO
    });

    // Ubah kondisi (petugas, relawan) atau data (admin)
    //
    //Future<FasilitasKebersihan> fasilitasKebersihanIdPatch(String id, FasilitasKebersihanInput fasilitasKebersihanInput) async
    test('test fasilitasKebersihanIdPatch', () async {
      // TODO
    });

    // Tambah fasilitas
    //
    //Future<FasilitasKebersihan> fasilitasKebersihanPost(FasilitasKebersihanInput fasilitasKebersihanInput) async
    test('test fasilitasKebersihanPost', () async {
      // TODO
    });

    // Penginapan & status
    //
    //Future<PenginapanGet200Response> penginapanGet({ String haulId }) async
    test('test penginapanGet', () async {
      // TODO
    });

    // Ubah penginapan / status tersedia-penuh
    //
    //Future<Penginapan> penginapanIdPatch(String id, PenginapanInput penginapanInput) async
    test('test penginapanIdPatch', () async {
      // TODO
    });

    // Tambah penginapan
    //
    //Future<Penginapan> penginapanPost(PenginapanInput penginapanInput) async
    test('test penginapanPost', () async {
      // TODO
    });

    // Posko kesehatan, nakes, ambulans
    //
    //Future<PoskoKesehatanGet200Response> poskoKesehatanGet({ String haulId }) async
    test('test poskoKesehatanGet', () async {
      // TODO
    });

    // Kunjungan agregat per jam (tanpa nama pasien; idempoten per client_uuid)
    //
    //Future poskoKesehatanIdKunjunganPost(String id, KunjunganInput kunjunganInput) async
    test('test poskoKesehatanIdKunjunganPost', () async {
      // TODO
    });

    // Ubah posko kesehatan
    //
    //Future<PoskoKesehatan> poskoKesehatanIdPatch(String id, PoskoKesehatanInput poskoKesehatanInput) async
    test('test poskoKesehatanIdPatch', () async {
      // TODO
    });

    // Tambah posko kesehatan
    //
    //Future<PoskoKesehatan> poskoKesehatanPost(PoskoKesehatanInput poskoKesehatanInput) async
    test('test poskoKesehatanPost', () async {
      // TODO
    });

  });
}
