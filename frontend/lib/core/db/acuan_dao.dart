import 'package:drift/drift.dart';
import 'package:smarthaul/core/db/database.dart';

part 'acuan_dao.g.dart';

/// Satu baris acuan: payload JSON mentah dari model codegen.
class BarisAcuan {
  const new({
    required this.id,
    required this.payload,
    required this.updatedAt,
  });

  final String id;
  final String payload;
  final String updatedAt;
}

@DriftAccessor()
class AcuanDao extends DatabaseAccessor<AppDatabase> with _$AcuanDaoMixin {
  new(super.attachedDatabase);

  void _pastikanKoleksi(String koleksi) {
    if (!koleksiAcuan.contains(koleksi)) {
      throw ArgumentError('Koleksi acuan tidak dikenal: $koleksi');
    }
  }

  /// Pull mengganti seluruh koleksi (docs/07), dalam satu transaksi.
  Future<void> gantiKoleksi(String koleksi, List<BarisAcuan> baris) {
    _pastikanKoleksi(koleksi);
    final tabel = 'acuan_$koleksi';
    return transaction(() async {
      await customStatement('DELETE FROM $tabel');
      for (final b in baris) {
        await customStatement(
          'INSERT INTO $tabel (id, payload, updated_at) VALUES (?, ?, ?)',
          [b.id, b.payload, b.updatedAt],
        );
      }
    });
  }

  /// Entri `dihapus` dari server ikut dihapus (docs/07).
  Future<void> hapusEntri(String tabel, String id) async {
    if (!koleksiAcuan.contains(tabel)) return;
    await customStatement('DELETE FROM acuan_$tabel WHERE id = ?', [id]);
  }

  TableInfo<Table, dynamic> _info(String koleksi) {
    return attachedDatabase.allTables
        .firstWhere((t) => t.actualTableName == 'acuan_$koleksi');
  }

  Future<List<BarisAcuan>> bacaKoleksi(String koleksi) {
    _pastikanKoleksi(koleksi);
    return customSelect(
      'SELECT id, payload, updated_at FROM acuan_$koleksi',
      readsFrom: {_info(koleksi)},
    ).map((b) => BarisAcuan(
          id: b.read<String>('id'),
          payload: b.read<String>('payload'),
          updatedAt: b.read<String>('updated_at'),
        )).get();
  }

  Stream<List<BarisAcuan>> pantauKoleksi(String koleksi) {
    _pastikanKoleksi(koleksi);
    return customSelect(
      'SELECT id, payload, updated_at FROM acuan_$koleksi',
      readsFrom: {_info(koleksi)},
    ).map((b) => BarisAcuan(
          id: b.read<String>('id'),
          payload: b.read<String>('payload'),
          updatedAt: b.read<String>('updated_at'),
        )).watch();
  }

  Future<void> hapusSemua() {
    return transaction(() async {
      for (final koleksi in koleksiAcuan) {
        await customStatement('DELETE FROM acuan_$koleksi');
      }
    });
  }
}
