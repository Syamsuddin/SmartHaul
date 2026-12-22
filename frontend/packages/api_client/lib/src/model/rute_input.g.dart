// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rute_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RuteInput _$RuteInputFromJson(Map<String, dynamic> json) => $checkedCreate(
  'RuteInput',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['haul_id', 'kode', 'nama', 'fase', 'zona_stiker_id'],
    );
    final val = RuteInput(
      haulId: $checkedConvert('haul_id', (v) => v as String),
      kode: $checkedConvert('kode', (v) => v as String),
      nama: $checkedConvert('nama', (v) => v as String),
      fase: $checkedConvert('fase', (v) => $enumDecode(_$FaseEnumMap, v)),
      zonaStikerId: $checkedConvert('zona_stiker_id', (v) => v as String),
      dasarResmi: $checkedConvert('dasar_resmi', (v) => v as String?),
      berlakuMulai: $checkedConvert(
        'berlaku_mulai',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      berlakuSelesai: $checkedConvert(
        'berlaku_selesai',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      kpTujuan: $checkedConvert(
        'kp_tujuan',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'haulId': 'haul_id',
    'zonaStikerId': 'zona_stiker_id',
    'dasarResmi': 'dasar_resmi',
    'berlakuMulai': 'berlaku_mulai',
    'berlakuSelesai': 'berlaku_selesai',
    'kpTujuan': 'kp_tujuan',
  },
);

Map<String, dynamic> _$RuteInputToJson(RuteInput instance) => <String, dynamic>{
  'haul_id': instance.haulId,
  'kode': instance.kode,
  'nama': instance.nama,
  'fase': _$FaseEnumMap[instance.fase]!,
  'zona_stiker_id': instance.zonaStikerId,
  'dasar_resmi': ?instance.dasarResmi,
  'berlaku_mulai': ?instance.berlakuMulai?.toIso8601String(),
  'berlaku_selesai': ?instance.berlakuSelesai?.toIso8601String(),
  'kp_tujuan': ?instance.kpTujuan,
};

const _$FaseEnumMap = {
  Fase.kedatangan: 'kedatangan',
  Fase.kepulangan: 'kepulangan',
};
