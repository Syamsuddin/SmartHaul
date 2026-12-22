// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ringkasan_ai.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RingkasanAi _$RingkasanAiFromJson(Map<String, dynamic> json) => $checkedCreate(
  'RingkasanAi',
  json,
  ($checkedConvert) {
    final val = RingkasanAi(
      id: $checkedConvert('id', (v) => v as String?),
      haulId: $checkedConvert('haul_id', (v) => v as String?),
      periodeMulai: $checkedConvert(
        'periode_mulai',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      periodeSelesai: $checkedConvert(
        'periode_selesai',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      isi: $checkedConvert('isi', (v) => v as String?),
      rekomendasi: $checkedConvert(
        'rekomendasi',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => RingkasanAiRekomendasiInner.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
      status: $checkedConvert(
        'status',
        (v) => $enumDecodeNullable(_$RingkasanAiStatusEnumEnumMap, v),
      ),
      dibuatAt: $checkedConvert(
        'dibuat_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'haulId': 'haul_id',
    'periodeMulai': 'periode_mulai',
    'periodeSelesai': 'periode_selesai',
    'dibuatAt': 'dibuat_at',
  },
);

Map<String, dynamic> _$RingkasanAiToJson(RingkasanAi instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'haul_id': ?instance.haulId,
      'periode_mulai': ?instance.periodeMulai?.toIso8601String(),
      'periode_selesai': ?instance.periodeSelesai?.toIso8601String(),
      'isi': ?instance.isi,
      'rekomendasi': ?instance.rekomendasi?.map((e) => e.toJson()).toList(),
      'status': ?_$RingkasanAiStatusEnumEnumMap[instance.status],
      'dibuat_at': ?instance.dibuatAt?.toIso8601String(),
    };

const _$RingkasanAiStatusEnumEnumMap = {
  RingkasanAiStatusEnum.antre: 'antre',
  RingkasanAiStatusEnum.selesai: 'selesai',
  RingkasanAiStatusEnum.gagal: 'gagal',
};
