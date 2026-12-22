// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'penginapan_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PenginapanInput _$PenginapanInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PenginapanInput',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['nama', 'geom']);
        final val = PenginapanInput(
          haulId: $checkedConvert('haul_id', (v) => v as String?),
          zonaKoordinasiId: $checkedConvert(
            'zona_koordinasi_id',
            (v) => v as String?,
          ),
          nama: $checkedConvert('nama', (v) => v as String),
          geom: $checkedConvert(
            'geom',
            (v) => Point.fromJson(v as Map<String, dynamic>),
          ),
          kapasitas: $checkedConvert('kapasitas', (v) => (v as num?)?.toInt()),
          kategori: $checkedConvert('kategori', (v) => v as String?),
          kontak: $checkedConvert('kontak', (v) => v as String?),
          status: $checkedConvert(
            'status',
            (v) => $enumDecodeNullable(_$PenginapanInputStatusEnumEnumMap, v),
          ),
          aktif: $checkedConvert('aktif', (v) => v as bool?),
        );
        return val;
      },
      fieldKeyMap: const {
        'haulId': 'haul_id',
        'zonaKoordinasiId': 'zona_koordinasi_id',
      },
    );

Map<String, dynamic> _$PenginapanInputToJson(PenginapanInput instance) =>
    <String, dynamic>{
      'haul_id': ?instance.haulId,
      'zona_koordinasi_id': ?instance.zonaKoordinasiId,
      'nama': instance.nama,
      'geom': instance.geom.toJson(),
      'kapasitas': ?instance.kapasitas,
      'kategori': ?instance.kategori,
      'kontak': ?instance.kontak,
      'status': ?_$PenginapanInputStatusEnumEnumMap[instance.status],
      'aktif': ?instance.aktif,
    };

const _$PenginapanInputStatusEnumEnumMap = {
  PenginapanInputStatusEnum.tersedia: 'tersedia',
  PenginapanInputStatusEnum.penuh: 'penuh',
  PenginapanInputStatusEnum.tutup: 'tutup',
};
