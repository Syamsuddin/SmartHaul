import 'package:test/test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';


/// tests for LaluLintasApi
void main() {
  final instance = SmarthaulApi().getLaluLintasApi();

  group(LaluLintasApi, () {
    // Ruas antara dua P (GeoJSON LineString) + kondisi terakhir
    //
    //Future<JalurGet200Response> jalurGet() async
    test('test jalurGet', () async {
      // TODO
    });

    // Lapor kondisi jalur (petugas, relawan, koord; idempoten per client_uuid)
    //
    //Future<KondisiJalur> jalurIdKondisiPost(String id, KondisiJalurInput kondisiJalurInput) async
    test('test jalurIdKondisiPost', () async {
      // TODO
    });

    // Ubah jalur
    //
    //Future<Jalur> jalurIdPatch(String id, JalurInput jalurInput) async
    test('test jalurIdPatch', () async {
      // TODO
    });

    // Tambah jalur (admin)
    //
    //Future<Jalur> jalurPost(JalurInput jalurInput) async
    test('test jalurPost', () async {
      // TODO
    });

    // Data KP, kapasitas Bus/R4/R2, terisi turunan
    //
    //Future<KantongParkirGet200Response> kantongParkirGet({ String haulId, String zonaStikerId }) async
    test('test kantongParkirGet', () async {
      // TODO
    });

    // Kendaraan masuk/keluar per jenis & stiker terlihat (idempoten per client_uuid)
    //
    //Future<KantongParkir> kantongParkirIdMutasiPost(String id, MutasiParkirInput mutasiParkirInput) async
    test('test kantongParkirIdMutasiPost', () async {
      // TODO
    });

    // Ubah KP / kapasitas / nonaktifkan
    //
    //Future<KantongParkir> kantongParkirIdPatch(String id, KantongParkirInput kantongParkirInput) async
    test('test kantongParkirIdPatch', () async {
      // TODO
    });

    // Tambah KP (admin)
    //
    //Future<KantongParkir> kantongParkirPost(KantongParkirInput kantongParkirInput) async
    test('test kantongParkirPost', () async {
      // TODO
    });

    // Titik sambung jalur utama (GeoJSON Point)
    //
    //Future<PersimpanganGet200Response> persimpanganGet() async
    test('test persimpanganGet', () async {
      // TODO
    });

    // Ubah persimpangan
    //
    //Future<Persimpangan> persimpanganIdPatch(String id, PersimpanganInput persimpanganInput) async
    test('test persimpanganIdPatch', () async {
      // TODO
    });

    // Tambah persimpangan (admin)
    //
    //Future<Persimpangan> persimpanganPost(PersimpanganInput persimpanganInput) async
    test('test persimpanganPost', () async {
      // TODO
    });

    // Bus/R4/R2 per zona stiker, per KP, per fase
    //
    //Future<RekapKendaraanGet200Response> rekapKendaraanGet({ String haulId, Fase fase, String kelompok }) async
    test('test rekapKendaraanGet', () async {
      // TODO
    });

    // Rute resmi per fase & zona stiker
    //
    //Future<RuteGet200Response> ruteGet({ String haulId, Fase fase, String zonaStikerId }) async
    test('test ruteGet', () async {
      // TODO
    });

    // Simpan urutan jalur rute; server menolak bila ruas tidak bersambung
    //
    //Future<Rute> ruteIdJalurPut(String id, RuteIdJalurPutRequest ruteIdJalurPutRequest) async
    test('test ruteIdJalurPut', () async {
      // TODO
    });

    // Ubah rute / masa berlaku
    //
    //Future<Rute> ruteIdPatch(String id, RuteInput ruteInput) async
    test('test ruteIdPatch', () async {
      // TODO
    });

    // Buat rute resmi dengan dasar surat (admin)
    //
    //Future<Rute> rutePost(RuteInput ruteInput) async
    test('test rutePost', () async {
      // TODO
    });

    // Warna stiker & cakupan asal per haul
    //
    //Future<ZonaStikerGet200Response> zonaStikerGet({ String haulId }) async
    test('test zonaStikerGet', () async {
      // TODO
    });

    // Ubah cakupan zona stiker
    //
    //Future<ZonaStiker> zonaStikerIdPatch(String id, ZonaStikerInput zonaStikerInput) async
    test('test zonaStikerIdPatch', () async {
      // TODO
    });

    // Tambah zona stiker (admin)
    //
    //Future<ZonaStiker> zonaStikerPost(ZonaStikerInput zonaStikerInput) async
    test('test zonaStikerPost', () async {
      // TODO
    });

  });
}
