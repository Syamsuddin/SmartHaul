// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_pull_response_dihapus_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SyncPullResponseDihapusInner _$SyncPullResponseDihapusInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SyncPullResponseDihapusInner', json, ($checkedConvert) {
  final val = SyncPullResponseDihapusInner(
    tabel: $checkedConvert('tabel', (v) => v as String?),
    id: $checkedConvert('id', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$SyncPullResponseDihapusInnerToJson(
  SyncPullResponseDihapusInner instance,
) => <String, dynamic>{'tabel': ?instance.tabel, 'id': ?instance.id};
