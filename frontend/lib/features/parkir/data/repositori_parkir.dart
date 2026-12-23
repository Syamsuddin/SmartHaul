import 'dart:convert';

import 'package:smarthaul/core/db/antrean_dao.dart';
import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/core/sync/uuid.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

/// Akses data pencatat KP: acuan hasil pull + antrean lokal (docs/07).
/// Mobile saja — web tidak punya pencatat offline (docs/08).
class RepositoriParkir {
  new(this._db);

  final AppDatabase _db;

  Stream<List<KantongParkir>> pantauKantong() {
    return _db.acuanDao.pantauKoleksi('kantong_parkir').map(
          (baris) => [
            for (final b in baris)
              KantongParkir.fromJson(
                jsonDecode(b.payload) as Map<String, dynamic>,
              ),
          ],
        );
  }

  Stream<List<ZonaStiker>> pantauStiker() {
    return _db.acuanDao.pantauKoleksi('zona_stiker').map(
          (baris) => [
            for (final b in baris)
              ZonaStiker.fromJson(
                jsonDecode(b.payload) as Map<String, dynamic>,
              ),
          ],
        );
  }

  Stream<Haul?> pantauHaul() {
    return _db.acuanDao.pantauKoleksi('haul').map(
          (baris) => baris.isEmpty
              ? null
              : Haul.fromJson(
                  jsonDecode(baris.first.payload) as Map<String, dynamic>,
                ),
        );
  }

  /// Delta kendaraan tertunda per KP: jumlah masuk dikurangi keluar,
  /// hanya baris berstatus antre (docs/26 angka server + tertunda).
  Stream<Map<String, int>> pantauTertundaPerKantong() {
    return _db.antreanDao.pantauSemua().map((baris) {
      final hasil = <String, int>{};
      for (final b in baris) {
        if (b.jenis != SyncPushRequestItemInnerJenisEnum.mutasiParkir.value ||
            b.status != StatusAntre.antre.name ||
            b.targetId == null) {
          continue;
        }
        final payload = MutasiParkirInput.fromJson(
          jsonDecode(b.payload) as Map<String, dynamic>,
        );
        final tanda = payload.arah == MutasiParkirInputArahEnum.masuk ? 1 : -1;
        hasil[b.targetId!] = (hasil[b.targetId!] ?? 0) + tanda * payload.jumlah;
      }
      return hasil;
    });
  }

  /// Satu ketukan = satu baris antrean atomik; uuid lahir bersama baris
  /// (docs/06 P-02). Mengembalikan uuid untuk keperluan undo.
  Future<String> catatMutasi({
    required String kantongParkirId,
    required MutasiParkirInputArahEnum arah,
    required JenisKendaraan jenis,
    required int jumlah,
    String? zonaStikerId,
    String? clientUuid,
    DateTime? waktu,
  }) async {
    final uuid = clientUuid ?? uuidAcak();
    final kini = waktu ?? DateTime.now().toUtc();
    final input = MutasiParkirInput(
      arah: arah,
      jenis: jenis,
      jumlah: jumlah,
      zonaStikerId: zonaStikerId,
      clientUuid: uuid,
      waktu: kini,
    );
    await _db.antreanDao.antre(
      clientUuid: uuid,
      jenis: SyncPushRequestItemInnerJenisEnum.mutasiParkir.value,
      payloadJson: jsonEncode(input.toJson()),
      waktu: kini,
      targetId: kantongParkirId,
    );
    return uuid;
  }
}
