import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/features/sync/domain/item_antrean.dart';

/// Halaman Status sinkronisasi membaca lewat repositori; halaman tidak
/// tahu perbedaan mobile (drift) vs web (online-only) — docs/08.
abstract class RepositoriStatusSync {
  Stream<List<ItemAntrean>> pantauAntrean();
  bool get punyaAntreanLokal;
}

class RepositoriStatusSyncMobile implements RepositoriStatusSync {
  new(this._db);

  final AppDatabase _db;

  @override
  bool get punyaAntreanLokal => true;

  @override
  Stream<List<ItemAntrean>> pantauAntrean() {
    return _db.antreanDao.pantauSemua().map(
      (baris) => [
        for (final b in baris)
          ItemAntrean(
            clientUuid: b.clientUuid,
            jenis: b.jenis,
            waktu: DateTime.parse(b.waktu),
            status: b.status,
            kodeError: b.kodeError,
            pesanError: b.pesanError,
            percobaan: b.percobaan,
          ),
      ],
    );
  }
}

/// Web tidak menyimpan antrean lokal; semua operasi online langsung.
class RepositoriStatusSyncWeb implements RepositoriStatusSync {
  @override
  bool get punyaAntreanLokal => false;

  @override
  Stream<List<ItemAntrean>> pantauAntrean() => Stream.value(const []);
}
