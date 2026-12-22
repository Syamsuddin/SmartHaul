// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_ringkasan_post_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiRingkasanPostRequest _$AiRingkasanPostRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AiRingkasanPostRequest', json, ($checkedConvert) {
  final val = AiRingkasanPostRequest(
    lingkup: $checkedConvert(
      'lingkup',
      (v) => $enumDecodeNullable(_$AiRingkasanPostRequestLingkupEnumEnumMap, v),
    ),
    lingkupId: $checkedConvert('lingkup_id', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'lingkupId': 'lingkup_id'});

Map<String, dynamic> _$AiRingkasanPostRequestToJson(
  AiRingkasanPostRequest instance,
) => <String, dynamic>{
  'lingkup': ?_$AiRingkasanPostRequestLingkupEnumEnumMap[instance.lingkup],
  'lingkup_id': ?instance.lingkupId,
};

const _$AiRingkasanPostRequestLingkupEnumEnumMap = {
  AiRingkasanPostRequestLingkupEnum.semua: 'semua',
  AiRingkasanPostRequestLingkupEnum.zonaKoordinasi: 'zona_koordinasi',
  AiRingkasanPostRequestLingkupEnum.organisasi: 'organisasi',
};
