import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for LaporanApi
void main() {
  final instance = SmarthaulApi().getLaporanApi();

  group(LaporanApi, () {
    // Laporan kejadian (lingkup peran)
    //
    //Future<LaporanGet200Response> laporanGet({ String haulId, JenisLaporan jenis, StatusLaporan status, int page, int perPage }) async
    test('test laporanGet', () async {
      // TODO
    });

    // Ubah status / prioritas / catatan
    //
    //Future<Laporan> laporanIdPatch(String id, LaporanPatch laporanPatch) async
    test('test laporanIdPatch', () async {
      // TODO
    });

    // Tugaskan relawan; status menjadi ditugaskan
    //
    //Future<Laporan> laporanIdTugaskanPost(String id, LaporanIdTugaskanPostRequest laporanIdTugaskanPostRequest) async
    test('test laporanIdTugaskanPost', () async {
      // TODO
    });

    // Buat laporan (idempoten per client_uuid)
    //
    //Future<Laporan> laporanPost(LaporanInput laporanInput) async
    test('test laporanPost', () async {
      // TODO
    });

    // Kotak masuk + draf AI
    //
    //Future<PesanWaGet200Response> pesanWaGet({ StatusPesanWa status, int page, int perPage }) async
    test('test pesanWaGet', () async {
      // TODO
    });

    // Petugas memverifikasi draf AI menjadi laporan (boleh mengoreksi isi draf)
    //
    //Future<Laporan> pesanWaIdJadikanLaporanPost(String id, LaporanInput laporanInput) async
    test('test pesanWaIdJadikanLaporanPost', () async {
      // TODO
    });

    // Verifikasi webhook Meta (hub.challenge)
    //
    //Future<String> webhookWaGet({ String hubPeriodMode, String hubPeriodVerifyToken, String hubPeriodChallenge }) async
    test('test webhookWaGet', () async {
      // TODO
    });

    // Terima pesan WA → antrean AI (tanda tangan X-Hub-Signature-256 wajib)
    //
    //Future webhookWaPost(Map<String, Object> requestBody) async
    test('test webhookWaPost', () async {
      // TODO
    });

  });
}
