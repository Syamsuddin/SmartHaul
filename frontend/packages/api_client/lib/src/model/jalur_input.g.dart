// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jalur_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JalurInput _$JalurInputFromJson(Map<String, dynamic> json) => $checkedCreate(
  'JalurInput',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['kode', 'nama', 'p_awal_id', 'p_akhir_id', 'geom'],
    );
    final val = JalurInput(
      kode: $checkedConvert('kode', (v) => v as String),
      nama: $checkedConvert('nama', (v) => v as String),
      pAwalId: $checkedConvert('p_awal_id', (v) => v as String),
      pAkhirId: $checkedConvert('p_akhir_id', (v) => v as String),
      geom: $checkedConvert(
        'geom',
        (v) => LineString.fromJson(v as Map<String, dynamic>),
      ),
      panjangM: $checkedConvert('panjang_m', (v) => (v as num?)?.toInt()),
      lajur: $checkedConvert('lajur', (v) => (v as num?)?.toInt()),
      aktif: $checkedConvert('aktif', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'pAwalId': 'p_awal_id',
    'pAkhirId': 'p_akhir_id',
    'panjangM': 'panjang_m',
  },
);

Map<String, dynamic> _$JalurInputToJson(JalurInput instance) =>
    <String, dynamic>{
      'kode': instance.kode,
      'nama': instance.nama,
      'p_awal_id': instance.pAwalId,
      'p_akhir_id': instance.pAkhirId,
      'geom': instance.geom.toJson(),
      'panjang_m': ?instance.panjangM,
      'lajur': ?instance.lajur,
      'aktif': ?instance.aktif,
    };
