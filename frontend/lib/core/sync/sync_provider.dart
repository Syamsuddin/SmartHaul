import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smarthaul/core/auth/klien_api.dart';
import 'package:smarthaul/core/auth/perangkat.dart';
import 'package:smarthaul/core/db/database_provider.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/sync_worker.dart';
import 'package:smarthaul/core/sync/tarik_data.dart';

part 'sync_provider.g.dart';

@Riverpod(keepAlive: true)
Future<TarikData> tarikData(Ref ref) async {
  final db = await ref.watch(databaseProvider.future);
  return TarikData(api: ref.watch(syncApiProvider), db: db);
}

/// Web online-only tanpa antrean (docs/08): worker null di web.
@Riverpod(keepAlive: true)
Future<SyncWorker?> syncWorker(Ref ref) async {
  if (kIsWeb) return null;
  final db = await ref.watch(databaseProvider.future);
  final worker = SyncWorker(
    api: ref.watch(syncApiProvider),
    db: db,
    tarik: TarikData(api: ref.watch(syncApiProvider), db: db),
    connectivity: Connectivity(),
    perangkatId: () => Perangkat(const FlutterSecureStorage()).id(),
  );
  ref.onDispose(worker.berhenti);
  worker.mulai();
  return worker;
}

@Riverpod(keepAlive: true)
Stream<StatusSync> statusSync(Ref ref) async* {
  final worker = await ref.watch(syncWorkerProvider.future);
  if (worker == null) {
    yield const StatusSync();
    return;
  }
  yield worker.terakhir;
  yield* worker.status;
}
