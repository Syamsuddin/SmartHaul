// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zona_stiker.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZonaStiker _$ZonaStikerFromJson(Map<String, dynamic> json) => $checkedCreate(
  'ZonaStiker',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['id', 'haul_id', 'warna', 'nama']);
    final val = ZonaStiker(
      id: $checkedConvert('id', (v) => v as String),
      haulId: $checkedConvert('haul_id', (v) => v as String),
      warna: $checkedConvert(
        'warna',
        (v) => $enumDecode(_$ZonaStikerWarnaEnumEnumMap, v),
      ),
      nama: $checkedConvert('nama', (v) => v as String),
      cakupanAsal: $checkedConvert(
        'cakupan_asal',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      dasarResmi: $checkedConvert('dasar_resmi', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'haulId': 'haul_id',
    'cakupanAsal': 'cakupan_asal',
    'dasarResmi': 'dasar_resmi',
  },
);

Map<String, dynamic> _$ZonaStikerToJson(ZonaStiker instance) =>
    <String, dynamic>{
      'id': instance.id,
      'haul_id': instance.haulId,
      'warna': _$ZonaStikerWarnaEnumEnumMap[instance.warna]!,
      'nama': instance.nama,
      'cakupan_asal': ?instance.cakupanAsal,
      'dasar_resmi': ?instance.dasarResmi,
    };

const _$ZonaStikerWarnaEnumEnumMap = {
  ZonaStikerWarnaEnum.biru: 'biru',
  ZonaStikerWarnaEnum.merah: 'merah',
  ZonaStikerWarnaEnum.kuning: 'kuning',
  ZonaStikerWarnaEnum.hijau: 'hijau',
  ZonaStikerWarnaEnum.putih: 'putih',
  ZonaStikerWarnaEnum.lainnya: 'lainnya',
};
