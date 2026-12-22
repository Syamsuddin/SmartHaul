import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for StrukturApi
void main() {
  final instance = SmarthaulApi().getStrukturApi();

  group(StrukturApi, () {
    // Angka haul sebelumnya per metrik
    //
    //Future<DataHistorisGet200Response> dataHistorisGet({ String haulId }) async
    test('test dataHistorisGet', () async {
      // TODO
    });

    // Koreksi angka historis
    //
    //Future dataHistorisIdPatch(String id, DataHistorisInput dataHistorisInput) async
    test('test dataHistorisIdPatch', () async {
      // TODO
    });

    // Tambah angka historis (admin)
    //
    //Future dataHistorisPost(DataHistorisInput dataHistorisInput) async
    test('test dataHistorisPost', () async {
      // TODO
    });

    // Daftar periode haul (pelaksanaan)
    //
    //Future<HaulGet200Response> haulGet() async
    test('test haulGet', () async {
      // TODO
    });

    // Ubah periode haul / tetapkan aktif
    //
    //Future<Haul> haulIdPatch(String id, HaulInput haulInput) async
    test('test haulIdPatch', () async {
      // TODO
    });

    // Buat periode haul (admin)
    //
    //Future<Haul> haulPost(HaulInput haulInput) async
    test('test haulPost', () async {
      // TODO
    });

    // Daftar organisasi mitra
    //
    //Future<InlineObject> organisasiGet({ int page, int perPage, String q }) async
    test('test organisasiGet', () async {
      // TODO
    });

    // Ubah / nonaktifkan organisasi
    //
    //Future<Organisasi> organisasiIdPatch(String id, OrganisasiInput organisasiInput) async
    test('test organisasiIdPatch', () async {
      // TODO
    });

    // Tambah organisasi mitra (admin)
    //
    //Future<Organisasi> organisasiPost(OrganisasiInput organisasiInput) async
    test('test organisasiPost', () async {
      // TODO
    });

    // Daftar akun (admin semua; koord zonanya)
    //
    //Future<InlineObject1> penggunaGet({ int page, int perPage, String q }) async
    test('test penggunaGet', () async {
      // TODO
    });

    // Ubah peran / modul / aktif
    //
    //Future<Pengguna> penggunaIdPatch(String id, PenggunaInput penggunaInput) async
    test('test penggunaIdPatch', () async {
      // TODO
    });

    // Buat akun & peran
    //
    //Future<Pengguna> penggunaPost(PenggunaInput penggunaInput) async
    test('test penggunaPost', () async {
      // TODO
    });

    // Posko per zona koordinasi
    //
    //Future<PoskoGet200Response> poskoGet({ String haulId, String zonaKoordinasiId, String q, int page, int perPage }) async
    test('test poskoGet', () async {
      // TODO
    });

    // Ubah / nonaktifkan posko
    //
    //Future<Posko> poskoIdPatch(String id, PoskoInput poskoInput) async
    test('test poskoIdPatch', () async {
      // TODO
    });

    // Tambah posko (admin, koord zonanya)
    //
    //Future<Posko> poskoPost(PoskoInput poskoInput) async
    test('test poskoPost', () async {
      // TODO
    });

    // Subposko di bawah posko
    //
    //Future<SubposkoGet200Response> subposkoGet({ String poskoId, String q, int page, int perPage }) async
    test('test subposkoGet', () async {
      // TODO
    });

    // Ubah / nonaktifkan subposko
    //
    //Future<Subposko> subposkoIdPatch(String id, SubposkoInput subposkoInput) async
    test('test subposkoIdPatch', () async {
      // TODO
    });

    // Tambah subposko (admin, koord zonanya)
    //
    //Future<Subposko> subposkoPost(SubposkoInput subposkoInput) async
    test('test subposkoPost', () async {
      // TODO
    });

    // Master kecamatan dan desa/kelurahan
    //
    //Future<WilayahGet200Response> wilayahGet({ String kecamatanId, String q }) async
    test('test wilayahGet', () async {
      // TODO
    });

    // Zona koordinasi (nomor, frekuensi, area) per haul
    //
    //Future<ZonaKoordinasiGet200Response> zonaKoordinasiGet({ String haulId }) async
    test('test zonaKoordinasiGet', () async {
      // TODO
    });

    // Ubah zona koordinasi
    //
    //Future<ZonaKoordinasi> zonaKoordinasiIdPatch(String id, ZonaKoordinasiInput zonaKoordinasiInput) async
    test('test zonaKoordinasiIdPatch', () async {
      // TODO
    });

    // Tambah zona koordinasi (admin)
    //
    //Future<ZonaKoordinasi> zonaKoordinasiPost(ZonaKoordinasiInput zonaKoordinasiInput) async
    test('test zonaKoordinasiPost', () async {
      // TODO
    });

  });
}
