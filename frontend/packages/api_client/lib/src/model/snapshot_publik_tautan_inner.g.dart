// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snapshot_publik_tautan_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SnapshotPublikTautanInner _$SnapshotPublikTautanInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SnapshotPublikTautanInner', json, ($checkedConvert) {
  final val = SnapshotPublikTautanInner(
    label: $checkedConvert('label', (v) => v as String?),
    url: $checkedConvert('url', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$SnapshotPublikTautanInnerToJson(
  SnapshotPublikTautanInner instance,
) => <String, dynamic>{'label': ?instance.label, 'url': ?instance.url};
