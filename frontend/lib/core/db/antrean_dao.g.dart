// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'antrean_dao.dart';

// ignore_for_file: type=lint
mixin _$AntreanDaoMixin on DatabaseAccessor<AppDatabase> {
  $AntreanKejadianTable get antreanKejadian => attachedDatabase.antreanKejadian;
  AntreanDaoManager get managers => AntreanDaoManager(this);
}

class AntreanDaoManager {
  final _$AntreanDaoMixin _db;
  AntreanDaoManager(this._db);
  $$AntreanKejadianTableTableManager get antreanKejadian =>
      $$AntreanKejadianTableTableManager(
        _db.attachedDatabase,
        _db.antreanKejadian,
      );
}
