import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smarthaul/core/db/database_provider.dart';
import 'package:smarthaul/features/sync/data/repositori_status_sync.dart';

part 'repositori_status_sync_provider.g.dart';

@Riverpod(keepAlive: true)
Future<RepositoriStatusSync> repositoriStatusSync(Ref ref) async {
  if (kIsWeb) return RepositoriStatusSyncWeb();
  return RepositoriStatusSyncMobile(await ref.watch(databaseProvider.future));
}
