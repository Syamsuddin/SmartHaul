import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:smarthaul/core/db/acuan_dao.dart';
import 'package:smarthaul/core/db/antrean_dao.dart';
import 'package:smarthaul/core/db/meta_sync_dao.dart';
import 'package:sqlite3/common.dart';

part 'database.g.dart';

/// Antrean satu-satunya jalan mutasi offline (docs/06 P-02, docs/07).
/// Baris tidak pernah dihapus karena galat jaringan atau 401.
class AntreanKejadian extends Table {
  TextColumn get clientUuid => text()();
  TextColumn get jenis => text()();
  TextColumn get targetId => text().nullable()();
  TextColumn get payload => text()();
  TextColumn get waktu => text()();
  TextColumn get status => text().withDefault(const Constant('antre'))();
  TextColumn get kodeError => text().nullable()();
  TextColumn get pesanError => text().nullable()();
  IntColumn get percobaan => integer().withDefault(const Constant(0))();
  TextColumn get kirimBerikutnyaAt => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {clientUuid};
}

/// Satu baris: terakhir_pull_at memakai server_time, bukan jam perangkat.
class MetaSync extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get terakhirPullAt => text().nullable()();
  TextColumn get haulId => text().nullable()();
  TextColumn get perangkatId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Bentuk baku semua tabel acuan_* (docs/07): id, payload, updated_at.
abstract class TabelAcuan extends Table {
  TextColumn get id => text()();
  TextColumn get payload => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class AcuanHaul extends TabelAcuan;

class AcuanPenugasan extends TabelAcuan;

class AcuanKantongParkir extends TabelAcuan;

class AcuanZonaStiker extends TabelAcuan;

class AcuanBarang extends TabelAcuan;

class AcuanDapur extends TabelAcuan;

class AcuanPosko extends TabelAcuan;

class AcuanSubposko extends TabelAcuan;

class AcuanPoskoKesehatan extends TabelAcuan;

class AcuanFasilitasKebersihan extends TabelAcuan;

class AcuanJalur extends TabelAcuan;

class AcuanLaporanSaya extends TabelAcuan;

class AcuanPengumuman extends TabelAcuan;

/// Koleksi pull yang disalin 1:1 ke `acuan_<koleksi>` (SyncPullResponse).
const koleksiAcuan = <String>{
  'haul',
  'penugasan',
  'kantong_parkir',
  'zona_stiker',
  'barang',
  'dapur',
  'posko',
  'subposko',
  'posko_kesehatan',
  'fasilitas_kebersihan',
  'jalur',
  'laporan_saya',
  'pengumuman',
};

@DriftDatabase(
  tables: [
    AntreanKejadian,
    MetaSync,
    AcuanHaul,
    AcuanPenugasan,
    AcuanKantongParkir,
    AcuanZonaStiker,
    AcuanBarang,
    AcuanDapur,
    AcuanPosko,
    AcuanSubposko,
    AcuanPoskoKesehatan,
    AcuanFasilitasKebersihan,
    AcuanJalur,
    AcuanLaporanSaya,
    AcuanPengumuman,
  ],
  daos: [AntreanDao, AcuanDao, MetaSyncDao],
)
class AppDatabase extends _$AppDatabase {
  new(super.e);

  /// Buka berkas dengan kunci sqlite3mc; gagal bila sandi salah.
  static QueryExecutor executorFile(File berkas, {required String kunci}) {
    return NativeDatabase(
      berkas,
      setup: (db) => _pasangKunci(db, kunci),
    );
  }

  /// sqlite3mc tidak mendukung kunci untuk basis data memori; untuk uji DAO.
  static QueryExecutor executorMemori() {
    return NativeDatabase.memory();
  }

  /// Untuk aplikasi: drift_flutter + hooks sqlite3mc (docs/09).
  static QueryExecutor executorAplikasi({required String kunci}) {
    return driftDatabase(
      name: 'smarthaul',
      native: DriftNativeOptions(
        setup: (db) => _pasangKunci(db, kunci),
      ),
    );
  }

  static void _pasangKunci(CommonDatabase db, String kunci) {
    if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(kunci)) {
      throw ArgumentError('Kunci basis data harus 64 digit heksadesimal.');
    }
    db.execute("PRAGMA key = '$kunci';");
    final cipher = db.select('PRAGMA cipher;');
    if (cipher.isEmpty || cipher.first.values.first == null) {
      throw StateError(
        'Basis data tidak terenkripsi (PRAGMA cipher kosong). '
        'Sumber sqlite3 harus sqlite3mc — periksa hooks di pubspec.',
      );
    }
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await into(metaSync).insert(const MetaSyncCompanion());
        },
      );
}
