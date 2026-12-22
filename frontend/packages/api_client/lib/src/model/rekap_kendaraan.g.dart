// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rekap_kendaraan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RekapKendaraan _$RekapKendaraanFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RekapKendaraan', json, ($checkedConvert) {
  final val = RekapKendaraan(
    kunci: $checkedConvert('kunci', (v) => v as String?),
    label: $checkedConvert('label', (v) => v as String?),
    fase: $checkedConvert('fase', (v) => $enumDecodeNullable(_$FaseEnumMap, v)),
    bus: $checkedConvert('bus', (v) => (v as num?)?.toInt()),
    r4: $checkedConvert('r4', (v) => (v as num?)?.toInt()),
    r2: $checkedConvert('r2', (v) => (v as num?)?.toInt()),
    tanpaStiker: $checkedConvert('tanpa_stiker', (v) => (v as num?)?.toInt()),
  );
  return val;
}, fieldKeyMap: const {'tanpaStiker': 'tanpa_stiker'});

Map<String, dynamic> _$RekapKendaraanToJson(RekapKendaraan instance) =>
    <String, dynamic>{
      'kunci': ?instance.kunci,
      'label': ?instance.label,
      'fase': ?_$FaseEnumMap[instance.fase],
      'bus': ?instance.bus,
      'r4': ?instance.r4,
      'r2': ?instance.r2,
      'tanpa_stiker': ?instance.tanpaStiker,
    };

const _$FaseEnumMap = {
  Fase.kedatangan: 'kedatangan',
  Fase.kepulangan: 'kepulangan',
};
