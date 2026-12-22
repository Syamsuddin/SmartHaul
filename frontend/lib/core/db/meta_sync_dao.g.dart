// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta_sync_dao.dart';

// ignore_for_file: type=lint
mixin _$MetaSyncDaoMixin on DatabaseAccessor<AppDatabase> {
  $MetaSyncTable get metaSync => attachedDatabase.metaSync;
  MetaSyncDaoManager get managers => MetaSyncDaoManager(this);
}

class MetaSyncDaoManager {
  final _$MetaSyncDaoMixin _db;
  MetaSyncDaoManager(this._db);
  $$MetaSyncTableTableManager get metaSync =>
      $$MetaSyncTableTableManager(_db.attachedDatabase, _db.metaSync);
}
