import 'package:drift/drift.dart';
import 'package:smarthaul/core/db/database.dart';

part 'meta_sync_dao.g.dart';

@DriftAccessor(tables: [MetaSync])
class MetaSyncDao extends DatabaseAccessor<AppDatabase>
    with _$MetaSyncDaoMixin {
  new(super.attachedDatabase);

  Future<MetaSyncData> baca() {
    return (select(metaSync)..where((t) => t.id.equals(1))).getSingle();
  }

  Stream<MetaSyncData> pantau() {
    return (select(metaSync)..where((t) => t.id.equals(1))).watchSingle();
  }

  Future<void> perbarui({
    String? terakhirPullAt,
    String? haulId,
    String? perangkatId,
  }) {
    return (update(metaSync)..where((t) => t.id.equals(1))).write(
      MetaSyncCompanion(
        terakhirPullAt: Value.absentIfNull(terakhirPullAt),
        haulId: Value.absentIfNull(haulId),
        perangkatId: Value.absentIfNull(perangkatId),
      ),
    );
  }

  Future<void> kosongkan() {
    return (update(metaSync)..where((t) => t.id.equals(1))).write(
      const MetaSyncCompanion(
        terakhirPullAt: Value(null),
        haulId: Value(null),
      ),
    );
  }
}
