// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'persimpangan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Persimpangan _$PersimpanganFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Persimpangan', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'kode', 'nama', 'geom']);
      final val = Persimpangan(
        id: $checkedConvert('id', (v) => v as String),
        kode: $checkedConvert('kode', (v) => v as String),
        nama: $checkedConvert('nama', (v) => v as String),
        geom: $checkedConvert(
          'geom',
          (v) => Point.fromJson(v as Map<String, dynamic>),
        ),
        gerbangWilayah: $checkedConvert('gerbang_wilayah', (v) => v as bool?),
        aktif: $checkedConvert('aktif', (v) => v as bool?),
      );
      return val;
    }, fieldKeyMap: const {'gerbangWilayah': 'gerbang_wilayah'});

Map<String, dynamic> _$PersimpanganToJson(Persimpangan instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kode': instance.kode,
      'nama': instance.nama,
      'geom': instance.geom.toJson(),
      'gerbang_wilayah': ?instance.gerbangWilayah,
      'aktif': ?instance.aktif,
    };
