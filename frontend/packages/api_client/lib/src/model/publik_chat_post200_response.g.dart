// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publik_chat_post200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublikChatPost200Response _$PublikChatPost200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PublikChatPost200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['jawaban']);
  final val = PublikChatPost200Response(
    jawaban: $checkedConvert('jawaban', (v) => v as String),
    sumber: $checkedConvert(
      'sumber',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
    arahkanKePosko: $checkedConvert('arahkan_ke_posko', (v) => v as bool?),
  );
  return val;
}, fieldKeyMap: const {'arahkanKePosko': 'arahkan_ke_posko'});

Map<String, dynamic> _$PublikChatPost200ResponseToJson(
  PublikChatPost200Response instance,
) => <String, dynamic>{
  'jawaban': instance.jawaban,
  'sumber': ?instance.sumber,
  'arahkan_ke_posko': ?instance.arahkanKePosko,
};
