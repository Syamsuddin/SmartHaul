// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zona_koordinasi_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZonaKoordinasiInput _$ZonaKoordinasiInputFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ZonaKoordinasiInput',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['haul_id', 'nomor', 'nama']);
    final val = ZonaKoordinasiInput(
      haulId: $checkedConvert('haul_id', (v) => v as String),
      nomor: $checkedConvert('nomor', (v) => (v as num).toInt()),
      nama: $checkedConvert('nama', (v) => v as String),
      frekuensiRadio: $checkedConvert('frekuensi_radio', (v) => v as String?),
      area: $checkedConvert('area', (v) => v as String?),
      keterangan: $checkedConvert('keterangan', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {'haulId': 'haul_id', 'frekuensiRadio': 'frekuensi_radio'},
);

Map<String, dynamic> _$ZonaKoordinasiInputToJson(
  ZonaKoordinasiInput instance,
) => <String, dynamic>{
  'haul_id': instance.haulId,
  'nomor': instance.nomor,
  'nama': instance.nama,
  'frekuensi_radio': ?instance.frekuensiRadio,
  'area': ?instance.area,
  'keterangan': ?instance.keterangan,
};
