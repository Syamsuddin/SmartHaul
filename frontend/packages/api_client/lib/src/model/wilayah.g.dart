// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wilayah.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Wilayah _$WilayahFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Wilayah', json, ($checkedConvert) {
      final val = Wilayah(
        id: $checkedConvert('id', (v) => v as String?),
        kode: $checkedConvert('kode', (v) => v as String?),
        nama: $checkedConvert('nama', (v) => v as String?),
        kecamatanId: $checkedConvert('kecamatan_id', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'kecamatanId': 'kecamatan_id'});

Map<String, dynamic> _$WilayahToJson(Wilayah instance) => <String, dynamic>{
  'id': ?instance.id,
  'kode': ?instance.kode,
  'nama': ?instance.nama,
  'kecamatan_id': ?instance.kecamatanId,
};
