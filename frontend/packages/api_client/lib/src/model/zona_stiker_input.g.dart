// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zona_stiker_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZonaStikerInput _$ZonaStikerInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'ZonaStikerInput',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['haul_id', 'warna', 'nama']);
        final val = ZonaStikerInput(
          haulId: $checkedConvert('haul_id', (v) => v as String),
          warna: $checkedConvert(
            'warna',
            (v) => $enumDecode(_$ZonaStikerInputWarnaEnumEnumMap, v),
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

Map<String, dynamic> _$ZonaStikerInputToJson(ZonaStikerInput instance) =>
    <String, dynamic>{
      'haul_id': instance.haulId,
      'warna': _$ZonaStikerInputWarnaEnumEnumMap[instance.warna]!,
      'nama': instance.nama,
      'cakupan_asal': ?instance.cakupanAsal,
      'dasar_resmi': ?instance.dasarResmi,
    };

const _$ZonaStikerInputWarnaEnumEnumMap = {
  ZonaStikerInputWarnaEnum.biru: 'biru',
  ZonaStikerInputWarnaEnum.merah: 'merah',
  ZonaStikerInputWarnaEnum.kuning: 'kuning',
  ZonaStikerInputWarnaEnum.hijau: 'hijau',
  ZonaStikerInputWarnaEnum.putih: 'putih',
  ZonaStikerInputWarnaEnum.lainnya: 'lainnya',
};
