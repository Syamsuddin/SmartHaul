// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dapur_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DapurInput _$DapurInputFromJson(Map<String, dynamic> json) => $checkedCreate(
  'DapurInput',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['nama', 'kapasitas_porsi']);
    final val = DapurInput(
      haulId: $checkedConvert('haul_id', (v) => v as String?),
      organisasiId: $checkedConvert('organisasi_id', (v) => v as String?),
      nama: $checkedConvert('nama', (v) => v as String),
      geom: $checkedConvert(
        'geom',
        (v) => v == null ? null : Point.fromJson(v as Map<String, dynamic>),
      ),
      kapasitasPorsi: $checkedConvert(
        'kapasitas_porsi',
        (v) => (v as num).toInt(),
      ),
      jamBuka: $checkedConvert('jam_buka', (v) => v as String?),
      aktif: $checkedConvert('aktif', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'haulId': 'haul_id',
    'organisasiId': 'organisasi_id',
    'kapasitasPorsi': 'kapasitas_porsi',
    'jamBuka': 'jam_buka',
  },
);

Map<String, dynamic> _$DapurInputToJson(DapurInput instance) =>
    <String, dynamic>{
      'haul_id': ?instance.haulId,
      'organisasi_id': ?instance.organisasiId,
      'nama': instance.nama,
      'geom': ?instance.geom?.toJson(),
      'kapasitas_porsi': instance.kapasitasPorsi,
      'jam_buka': ?instance.jamBuka,
      'aktif': ?instance.aktif,
    };
