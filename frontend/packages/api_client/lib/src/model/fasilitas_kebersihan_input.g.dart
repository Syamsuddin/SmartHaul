// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fasilitas_kebersihan_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FasilitasKebersihanInput _$FasilitasKebersihanInputFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FasilitasKebersihanInput', json, ($checkedConvert) {
  final val = FasilitasKebersihanInput(
    haulId: $checkedConvert('haul_id', (v) => v as String?),
    jenis: $checkedConvert(
      'jenis',
      (v) => $enumDecodeNullable(_$JenisFasilitasEnumMap, v),
    ),
    nama: $checkedConvert('nama', (v) => v as String?),
    geom: $checkedConvert(
      'geom',
      (v) => v == null ? null : Point.fromJson(v as Map<String, dynamic>),
    ),
    kondisi: $checkedConvert(
      'kondisi',
      (v) => $enumDecodeNullable(_$KondisiFasilitasEnumMap, v),
    ),
    clientUuid: $checkedConvert('client_uuid', (v) => v as String?),
    waktu: $checkedConvert(
      'waktu',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    aktif: $checkedConvert('aktif', (v) => v as bool?),
  );
  return val;
}, fieldKeyMap: const {'haulId': 'haul_id', 'clientUuid': 'client_uuid'});

Map<String, dynamic> _$FasilitasKebersihanInputToJson(
  FasilitasKebersihanInput instance,
) => <String, dynamic>{
  'haul_id': ?instance.haulId,
  'jenis': ?_$JenisFasilitasEnumMap[instance.jenis],
  'nama': ?instance.nama,
  'geom': ?instance.geom?.toJson(),
  'kondisi': ?_$KondisiFasilitasEnumMap[instance.kondisi],
  'client_uuid': ?instance.clientUuid,
  'waktu': ?instance.waktu?.toIso8601String(),
  'aktif': ?instance.aktif,
};

const _$JenisFasilitasEnumMap = {
  JenisFasilitas.toilet: 'toilet',
  JenisFasilitas.airWudhu: 'air_wudhu',
  JenisFasilitas.tps: 'tps',
};

const _$KondisiFasilitasEnumMap = {
  KondisiFasilitas.baik: 'baik',
  KondisiFasilitas.perluPerhatian: 'perlu_perhatian',
  KondisiFasilitas.rusak: 'rusak',
  KondisiFasilitas.penuh: 'penuh',
};
