// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snapshot_publik_jalur_ditutup_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SnapshotPublikJalurDitutupInner _$SnapshotPublikJalurDitutupInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SnapshotPublikJalurDitutupInner', json, ($checkedConvert) {
  final val = SnapshotPublikJalurDitutupInner(
    kode: $checkedConvert('kode', (v) => v as String?),
    nama: $checkedConvert('nama', (v) => v as String?),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(_$StatusJalurEnumMap, v),
    ),
  );
  return val;
});

Map<String, dynamic> _$SnapshotPublikJalurDitutupInnerToJson(
  SnapshotPublikJalurDitutupInner instance,
) => <String, dynamic>{
  'kode': ?instance.kode,
  'nama': ?instance.nama,
  'status': ?_$StatusJalurEnumMap[instance.status],
};

const _$StatusJalurEnumMap = {
  StatusJalur.lancar: 'lancar',
  StatusJalur.padat: 'padat',
  StatusJalur.macet: 'macet',
  StatusJalur.ditutup: 'ditutup',
};
