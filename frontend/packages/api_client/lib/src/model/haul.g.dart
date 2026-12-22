// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'haul.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Haul _$HaulFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Haul',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['id', 'ke', 'nama', 'status']);
    final val = Haul(
      id: $checkedConvert('id', (v) => v as String),
      ke: $checkedConvert('ke', (v) => (v as num).toInt()),
      nama: $checkedConvert('nama', (v) => v as String),
      tanggalPuncak: $checkedConvert(
        'tanggal_puncak',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(_$HaulStatusEnumEnumMap, v),
      ),
      faseAktif: $checkedConvert(
        'fase_aktif',
        (v) => $enumDecodeNullable(_$FaseEnumMap, v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'tanggalPuncak': 'tanggal_puncak',
    'faseAktif': 'fase_aktif',
  },
);

Map<String, dynamic> _$HaulToJson(Haul instance) => <String, dynamic>{
  'id': instance.id,
  'ke': instance.ke,
  'nama': instance.nama,
  'tanggal_puncak': ?instance.tanggalPuncak?.toIso8601String(),
  'status': _$HaulStatusEnumEnumMap[instance.status]!,
  'fase_aktif': ?_$FaseEnumMap[instance.faseAktif],
};

const _$HaulStatusEnumEnumMap = {
  HaulStatusEnum.persiapan: 'persiapan',
  HaulStatusEnum.aktif: 'aktif',
  HaulStatusEnum.selesai: 'selesai',
};

const _$FaseEnumMap = {
  Fase.kedatangan: 'kedatangan',
  Fase.kepulangan: 'kepulangan',
};
