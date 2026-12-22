// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snapshot_publik_zona_stiker_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SnapshotPublikZonaStikerInner _$SnapshotPublikZonaStikerInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SnapshotPublikZonaStikerInner', json, ($checkedConvert) {
  final val = SnapshotPublikZonaStikerInner(
    id: $checkedConvert('id', (v) => v as String?),
    warna: $checkedConvert('warna', (v) => v as String?),
    nama: $checkedConvert('nama', (v) => v as String?),
    cakupanAsal: $checkedConvert(
      'cakupan_asal',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
  );
  return val;
}, fieldKeyMap: const {'cakupanAsal': 'cakupan_asal'});

Map<String, dynamic> _$SnapshotPublikZonaStikerInnerToJson(
  SnapshotPublikZonaStikerInner instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'warna': ?instance.warna,
  'nama': ?instance.nama,
  'cakupan_asal': ?instance.cakupanAsal,
};
