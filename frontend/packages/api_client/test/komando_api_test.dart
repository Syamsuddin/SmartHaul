import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for KomandoApi
void main() {
  final instance = SmarthaulApi().getKomandoApi();

  group(KomandoApi, () {
    // Ringkasan AI tersimpan (terbaru dulu)
    //
    //Future<AiRingkasanGet200Response> aiRingkasanGet({ String haulId, int page }) async
    test('test aiRingkasanGet', () async {
      // TODO
    });

    // Minta ringkasan baru (antrean; 202 lalu poll GET)
    //
    //Future<AiRingkasanPost202Response> aiRingkasanPost({ AiRingkasanPostRequest aiRingkasanPostRequest }) async
    test('test aiRingkasanPost', () async {
      // TODO
    });

    // Ringkasan semua modul untuk lingkup pengguna
    //
    //Future<Dasbor> dasborGet({ String haulId }) async
    test('test dasborGet', () async {
      // TODO
    });

    // Rekap relawan, posko, logistik, dapur per zona koordinasi / posko / haul; format json atau xlsx
    //
    //Future<Rekap> laporanRekapGet({ String haulId, String kelompok, String format }) async
    test('test laporanRekapGet', () async {
      // TODO
    });

    // Pengumuman (draf & terbit) sesuai lingkup
    //
    //Future<PengumumanGet200Response> pengumumanGet({ String status, int page, int perPage }) async
    test('test pengumumanGet', () async {
      // TODO
    });

    // Ubah draf / cabut
    //
    //Future<Pengumuman> pengumumanIdPatch(String id, PengumumanInput pengumumanInput) async
    test('test pengumumanIdPatch', () async {
      // TODO
    });

    // Terbitkan + push FCM. Sasaran publik: admin saja (gerbang manusia: konfirmasi ulang)
    //
    //Future<Pengumuman> pengumumanIdTerbitkanPost(String id, PengumumanIdTerbitkanPostRequest pengumumanIdTerbitkanPostRequest) async
    test('test pengumumanIdTerbitkanPost', () async {
      // TODO
    });

    // Buat draf pengumuman
    //
    //Future<Pengumuman> pengumumanPost(PengumumanInput pengumumanInput) async
    test('test pengumumanPost', () async {
      // TODO
    });

    // Lapisan GeoJSON internal (posko, subposko, KP, jalur, persimpangan, posko kesehatan, dapur, penginapan, fasilitas, laporan aktif)
    //
    //Future<FeatureCollection> petaGet({ String haulId, List<String> lapisan }) async
    test('test petaGet', () async {
      // TODO
    });

    // Prediksi tersimpan per objek
    //
    //Future<PrediksiGet200Response> prediksiGet({ String haulId }) async
    test('test prediksiGet', () async {
      // TODO
    });

    // Hitung ulang prediksi dari data historis (admin; antrean)
    //
    //Future prediksiPost() async
    test('test prediksiPost', () async {
      // TODO
    });

  });
}
