// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rute_id_jalur_put_request_jalur_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RuteIdJalurPutRequestJalurInner _$RuteIdJalurPutRequestJalurInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RuteIdJalurPutRequestJalurInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['jalur_id', 'arah']);
  final val = RuteIdJalurPutRequestJalurInner(
    jalurId: $checkedConvert('jalur_id', (v) => v as String),
    arah: $checkedConvert(
      'arah',
      (v) => $enumDecode(_$RuteIdJalurPutRequestJalurInnerArahEnumEnumMap, v),
    ),
  );
  return val;
}, fieldKeyMap: const {'jalurId': 'jalur_id'});

Map<String, dynamic> _$RuteIdJalurPutRequestJalurInnerToJson(
  RuteIdJalurPutRequestJalurInner instance,
) => <String, dynamic>{
  'jalur_id': instance.jalurId,
  'arah': _$RuteIdJalurPutRequestJalurInnerArahEnumEnumMap[instance.arah]!,
};

const _$RuteIdJalurPutRequestJalurInnerArahEnumEnumMap = {
  RuteIdJalurPutRequestJalurInnerArahEnum.searah: 'searah',
  RuteIdJalurPutRequestJalurInnerArahEnum.berlawanan: 'berlawanan',
};
