// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'barang_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BarangInput _$BarangInputFromJson(Map<String, dynamic> json) => $checkedCreate(
  'BarangInput',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['nama', 'satuan']);
    final val = BarangInput(
      haulId: $checkedConvert('haul_id', (v) => v as String?),
      organisasiId: $checkedConvert('organisasi_id', (v) => v as String?),
      nama: $checkedConvert('nama', (v) => v as String),
      kategori: $checkedConvert('kategori', (v) => v as String?),
      satuan: $checkedConvert('satuan', (v) => v as String),
      kebutuhan: $checkedConvert('kebutuhan', (v) => v as num?),
      ambangMin: $checkedConvert('ambang_min', (v) => v as num?),
      aktif: $checkedConvert('aktif', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'haulId': 'haul_id',
    'organisasiId': 'organisasi_id',
    'ambangMin': 'ambang_min',
  },
);

Map<String, dynamic> _$BarangInputToJson(BarangInput instance) =>
    <String, dynamic>{
      'haul_id': ?instance.haulId,
      'organisasi_id': ?instance.organisasiId,
      'nama': instance.nama,
      'kategori': ?instance.kategori,
      'satuan': instance.satuan,
      'kebutuhan': ?instance.kebutuhan,
      'ambang_min': ?instance.ambangMin,
      'aktif': ?instance.aktif,
    };
