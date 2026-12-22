// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'penginapan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Penginapan _$PenginapanFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Penginapan',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['id', 'nama', 'geom', 'status']);
    final val = Penginapan(
      id: $checkedConvert('id', (v) => v as String),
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
        (v) => $enumDecode(_$PenginapanStatusEnumEnumMap, v),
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

Map<String, dynamic> _$PenginapanToJson(Penginapan instance) =>
    <String, dynamic>{
      'id': instance.id,
      'haul_id': ?instance.haulId,
      'zona_koordinasi_id': ?instance.zonaKoordinasiId,
      'nama': instance.nama,
      'geom': instance.geom.toJson(),
      'kapasitas': ?instance.kapasitas,
      'kategori': ?instance.kategori,
      'kontak': ?instance.kontak,
      'status': _$PenginapanStatusEnumEnumMap[instance.status]!,
      'aktif': ?instance.aktif,
    };

const _$PenginapanStatusEnumEnumMap = {
  PenginapanStatusEnum.tersedia: 'tersedia',
  PenginapanStatusEnum.penuh: 'penuh',
  PenginapanStatusEnum.tutup: 'tutup',
};
