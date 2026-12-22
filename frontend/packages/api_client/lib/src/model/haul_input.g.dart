// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'haul_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HaulInput _$HaulInputFromJson(Map<String, dynamic> json) => $checkedCreate(
  'HaulInput',
  json,
  ($checkedConvert) {
    final val = HaulInput(
      ke: $checkedConvert('ke', (v) => (v as num?)?.toInt()),
      nama: $checkedConvert('nama', (v) => v as String?),
      tanggalPuncak: $checkedConvert(
        'tanggal_puncak',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      status: $checkedConvert(
        'status',
        (v) => $enumDecodeNullable(_$HaulInputStatusEnumEnumMap, v),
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

Map<String, dynamic> _$HaulInputToJson(HaulInput instance) => <String, dynamic>{
  'ke': ?instance.ke,
  'nama': ?instance.nama,
  'tanggal_puncak': ?instance.tanggalPuncak?.toIso8601String(),
  'status': ?_$HaulInputStatusEnumEnumMap[instance.status],
  'fase_aktif': ?_$FaseEnumMap[instance.faseAktif],
};

const _$HaulInputStatusEnumEnumMap = {
  HaulInputStatusEnum.persiapan: 'persiapan',
  HaulInputStatusEnum.aktif: 'aktif',
  HaulInputStatusEnum.selesai: 'selesai',
};

const _$FaseEnumMap = {
  Fase.kedatangan: 'kedatangan',
  Fase.kepulangan: 'kepulangan',
};
