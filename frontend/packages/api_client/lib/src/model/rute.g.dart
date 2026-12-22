// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rute.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Rute _$RuteFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Rute',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'id',
        'haul_id',
        'kode',
        'nama',
        'fase',
        'zona_stiker_id',
      ],
    );
    final val = Rute(
      id: $checkedConvert('id', (v) => v as String),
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
      jalur: $checkedConvert(
        'jalur',
        (v) => (v as List<dynamic>?)
            ?.map((e) => RuteJalurInner.fromJson(e as Map<String, dynamic>))
            .toList(),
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

Map<String, dynamic> _$RuteToJson(Rute instance) => <String, dynamic>{
  'id': instance.id,
  'haul_id': instance.haulId,
  'kode': instance.kode,
  'nama': instance.nama,
  'fase': _$FaseEnumMap[instance.fase]!,
  'zona_stiker_id': instance.zonaStikerId,
  'dasar_resmi': ?instance.dasarResmi,
  'berlaku_mulai': ?instance.berlakuMulai?.toIso8601String(),
  'berlaku_selesai': ?instance.berlakuSelesai?.toIso8601String(),
  'jalur': ?instance.jalur?.map((e) => e.toJson()).toList(),
  'kp_tujuan': ?instance.kpTujuan,
};

const _$FaseEnumMap = {
  Fase.kedatangan: 'kedatangan',
  Fase.kepulangan: 'kepulangan',
};
