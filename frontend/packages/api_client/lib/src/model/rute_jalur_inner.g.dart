// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rute_jalur_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RuteJalurInner _$RuteJalurInnerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RuteJalurInner', json, ($checkedConvert) {
      final val = RuteJalurInner(
        urutan: $checkedConvert('urutan', (v) => (v as num?)?.toInt()),
        jalurId: $checkedConvert('jalur_id', (v) => v as String?),
        kode: $checkedConvert('kode', (v) => v as String?),
        arah: $checkedConvert(
          'arah',
          (v) => $enumDecodeNullable(_$RuteJalurInnerArahEnumEnumMap, v),
        ),
      );
      return val;
    }, fieldKeyMap: const {'jalurId': 'jalur_id'});

Map<String, dynamic> _$RuteJalurInnerToJson(RuteJalurInner instance) =>
    <String, dynamic>{
      'urutan': ?instance.urutan,
      'jalur_id': ?instance.jalurId,
      'kode': ?instance.kode,
      'arah': ?_$RuteJalurInnerArahEnumEnumMap[instance.arah],
    };

const _$RuteJalurInnerArahEnumEnumMap = {
  RuteJalurInnerArahEnum.searah: 'searah',
  RuteJalurInnerArahEnum.berlawanan: 'berlawanan',
};
