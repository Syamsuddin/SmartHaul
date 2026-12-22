// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posko_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PoskoInput _$PoskoInputFromJson(Map<String, dynamic> json) => $checkedCreate(
  'PoskoInput',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['zona_koordinasi_id', 'nama', 'geom'],
    );
    final val = PoskoInput(
      zonaKoordinasiId: $checkedConvert(
        'zona_koordinasi_id',
        (v) => v as String,
      ),
      nomor: $checkedConvert('nomor', (v) => (v as num?)?.toInt()),
      nama: $checkedConvert('nama', (v) => v as String),
      geom: $checkedConvert(
        'geom',
        (v) => Point.fromJson(v as Map<String, dynamic>),
      ),
      frekuensiRadio: $checkedConvert('frekuensi_radio', (v) => v as String?),
      aktif: $checkedConvert('aktif', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'zonaKoordinasiId': 'zona_koordinasi_id',
    'frekuensiRadio': 'frekuensi_radio',
  },
);

Map<String, dynamic> _$PoskoInputToJson(PoskoInput instance) =>
    <String, dynamic>{
      'zona_koordinasi_id': instance.zonaKoordinasiId,
      'nomor': ?instance.nomor,
      'nama': instance.nama,
      'geom': instance.geom.toJson(),
      'frekuensi_radio': ?instance.frekuensiRadio,
      'aktif': ?instance.aktif,
    };
