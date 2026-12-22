import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/core/db/kunci_database.dart';

part 'database_provider.g.dart';

/// Web tidak memakai drift (docs/08): repositori web membaca API langsung.
@Riverpod(keepAlive: true)
Future<AppDatabase> database(Ref ref) async {
  if (kIsWeb) {
    throw UnsupportedError('Web tanpa basis data lokal (docs/08).');
  }
  final kunci =
      await KunciDatabase(const FlutterSecureStorage()).ambilAtauBuat();
  final db = AppDatabase(AppDatabase.executorAplikasi(kunci: kunci));
  ref.onDispose(db.close);
  return db;
}
