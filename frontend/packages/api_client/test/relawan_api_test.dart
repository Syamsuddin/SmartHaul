import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for RelawanApi
void main() {
  final instance = SmarthaulApi().getRelawanApi();

  group(RelawanApi, () {
    // Check-in dari QR kartu (idempoten per client_uuid)
    //
    //Future<Penugasan> checkinPost(CheckinPostRequest checkinPostRequest) async
    test('test checkinPost', () async {
      // TODO
    });

    // Shift & tugas (relawan hanya miliknya)
    //
    //Future<PenugasanGet200Response> penugasanGet({ String haulId, String relawanId, String poskoId, int page, int perPage }) async
    test('test penugasanGet', () async {
      // TODO
    });

    // Ubah shift / status penugasan
    //
    //Future<Penugasan> penugasanIdPatch(String id, PenugasanInput penugasanInput) async
    test('test penugasanIdPatch', () async {
      // TODO
    });

    // Tugaskan relawan aktif ke posko/subposko
    //
    //Future<Penugasan> penugasanPost(PenugasanInput penugasanInput) async
    test('test penugasanPost', () async {
      // TODO
    });

    // Daftar relawan (lingkup peran)
    //
    //Future<RelawanGet200Response> relawanGet({ String haulId, StatusKeanggotaan statusKeanggotaan, String poskoId, String q, int page, int perPage }) async
    test('test relawanGet', () async {
      // TODO
    });

    // Foto KTP / pas foto dari penyimpanan privat; setiap akses dicatat di log_audit
    //
    //Future<MultipartFile> relawanIdDokumenJenisGet(String id, String jenis) async
    test('test relawanIdDokumenJenisGet', () async {
      // TODO
    });

    // Kartu identitas PDF (admin, koord, relawan miliknya; hanya status aktif)
    //
    //Future<MultipartFile> relawanIdKartuGet(String id) async
    test('test relawanIdKartuGet', () async {
      // TODO
    });

    // Ubah data relawan
    //
    //Future<Relawan> relawanIdPatch(String id, RelawanInput relawanInput) async
    test('test relawanIdPatch', () async {
      // TODO
    });

    // calon → aktif atau ditolak (admin, koord zonanya)
    //
    //Future<Relawan> relawanIdVerifikasiPost(String id, RelawanIdVerifikasiPostRequest relawanIdVerifikasiPostRequest) async
    test('test relawanIdVerifikasiPost', () async {
      // TODO
    });

    // Impor massal CSV (admin, koord)
    //
    //Future<RelawanImporPost202Response> relawanImporPost(MultipartFile berkas, { String haulId }) async
    test('test relawanImporPost', () async {
      // TODO
    });

    // Daftarkan relawan (status calon)
    //
    //Future<Relawan> relawanPost(RelawanInput relawanInput) async
    test('test relawanPost', () async {
      // TODO
    });

  });
}
