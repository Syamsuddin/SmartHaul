// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posko_kesehatan_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PoskoKesehatanInput _$PoskoKesehatanInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PoskoKesehatanInput',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['nama', 'geom']);
        final val = PoskoKesehatanInput(
          haulId: $checkedConvert('haul_id', (v) => v as String?),
          organisasiId: $checkedConvert('organisasi_id', (v) => v as String?),
          nama: $checkedConvert('nama', (v) => v as String),
          geom: $checkedConvert(
            'geom',
            (v) => Point.fromJson(v as Map<String, dynamic>),
          ),
          nakes: $checkedConvert('nakes', (v) => (v as num?)?.toInt()),
          ambulans: $checkedConvert('ambulans', (v) => (v as num?)?.toInt()),
          idTimInduk: $checkedConvert('id_tim_induk', (v) => v as String?),
          aktif: $checkedConvert('aktif', (v) => v as bool?),
        );
        return val;
      },
      fieldKeyMap: const {
        'haulId': 'haul_id',
        'organisasiId': 'organisasi_id',
        'idTimInduk': 'id_tim_induk',
      },
    );

Map<String, dynamic> _$PoskoKesehatanInputToJson(
  PoskoKesehatanInput instance,
) => <String, dynamic>{
  'haul_id': ?instance.haulId,
  'organisasi_id': ?instance.organisasiId,
  'nama': instance.nama,
  'geom': instance.geom.toJson(),
  'nakes': ?instance.nakes,
  'ambulans': ?instance.ambulans,
  'id_tim_induk': ?instance.idTimInduk,
  'aktif': ?instance.aktif,
};
