// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'persimpangan_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PersimpanganInput _$PersimpanganInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PersimpanganInput', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['kode', 'nama', 'geom']);
      final val = PersimpanganInput(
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

Map<String, dynamic> _$PersimpanganInputToJson(PersimpanganInput instance) =>
    <String, dynamic>{
      'kode': instance.kode,
      'nama': instance.nama,
      'geom': instance.geom.toJson(),
      'gerbang_wilayah': ?instance.gerbangWilayah,
      'aktif': ?instance.aktif,
    };
