// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snapshot_publik_pengumuman_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SnapshotPublikPengumumanInner _$SnapshotPublikPengumumanInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SnapshotPublikPengumumanInner', json, ($checkedConvert) {
  final val = SnapshotPublikPengumumanInner(
    judul: $checkedConvert('judul', (v) => v as String?),
    isi: $checkedConvert('isi', (v) => v as String?),
    terbitAt: $checkedConvert(
      'terbit_at',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
}, fieldKeyMap: const {'terbitAt': 'terbit_at'});

Map<String, dynamic> _$SnapshotPublikPengumumanInnerToJson(
  SnapshotPublikPengumumanInner instance,
) => <String, dynamic>{
  'judul': ?instance.judul,
  'isi': ?instance.isi,
  'terbit_at': ?instance.terbitAt?.toIso8601String(),
};
