// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'barang.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Barang _$BarangFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Barang',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['id', 'nama', 'satuan', 'stok']);
    final val = Barang(
      id: $checkedConvert('id', (v) => v as String),
      haulId: $checkedConvert('haul_id', (v) => v as String?),
      organisasiId: $checkedConvert('organisasi_id', (v) => v as String?),
      nama: $checkedConvert('nama', (v) => v as String),
      kategori: $checkedConvert('kategori', (v) => v as String?),
      satuan: $checkedConvert('satuan', (v) => v as String),
      kebutuhan: $checkedConvert('kebutuhan', (v) => v as num?),
      ambangMin: $checkedConvert('ambang_min', (v) => v as num?),
      stok: $checkedConvert('stok', (v) => v as num),
      diBawahAmbang: $checkedConvert('di_bawah_ambang', (v) => v as bool?),
      aktif: $checkedConvert('aktif', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'haulId': 'haul_id',
    'organisasiId': 'organisasi_id',
    'ambangMin': 'ambang_min',
    'diBawahAmbang': 'di_bawah_ambang',
  },
);

Map<String, dynamic> _$BarangToJson(Barang instance) => <String, dynamic>{
  'id': instance.id,
  'haul_id': ?instance.haulId,
  'organisasi_id': ?instance.organisasiId,
  'nama': instance.nama,
  'kategori': ?instance.kategori,
  'satuan': instance.satuan,
  'kebutuhan': ?instance.kebutuhan,
  'ambang_min': ?instance.ambangMin,
  'stok': instance.stok,
  'di_bawah_ambang': ?instance.diBawahAmbang,
  'aktif': ?instance.aktif,
};
