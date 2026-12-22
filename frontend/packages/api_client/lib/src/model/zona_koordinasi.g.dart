// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zona_koordinasi.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZonaKoordinasi _$ZonaKoordinasiFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ZonaKoordinasi',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['id', 'haul_id', 'nomor', 'nama']);
    final val = ZonaKoordinasi(
      id: $checkedConvert('id', (v) => v as String),
      haulId: $checkedConvert('haul_id', (v) => v as String),
      nomor: $checkedConvert('nomor', (v) => (v as num).toInt()),
      nama: $checkedConvert('nama', (v) => v as String),
      frekuensiRadio: $checkedConvert('frekuensi_radio', (v) => v as String?),
      area: $checkedConvert('area', (v) => v as String?),
      keterangan: $checkedConvert('keterangan', (v) => v as String?),
      jumlahPosko: $checkedConvert('jumlah_posko', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'haulId': 'haul_id',
    'frekuensiRadio': 'frekuensi_radio',
    'jumlahPosko': 'jumlah_posko',
  },
);

Map<String, dynamic> _$ZonaKoordinasiToJson(ZonaKoordinasi instance) =>
    <String, dynamic>{
      'id': instance.id,
      'haul_id': instance.haulId,
      'nomor': instance.nomor,
      'nama': instance.nama,
      'frekuensi_radio': ?instance.frekuensiRadio,
      'area': ?instance.area,
      'keterangan': ?instance.keterangan,
      'jumlah_posko': ?instance.jumlahPosko,
    };
