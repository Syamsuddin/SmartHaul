// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publik_chat_post_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublikChatPostRequest _$PublikChatPostRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PublikChatPostRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['pesan']);
  final val = PublikChatPostRequest(
    pesan: $checkedConvert('pesan', (v) => v as String),
    sesi: $checkedConvert('sesi', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$PublikChatPostRequestToJson(
  PublikChatPostRequest instance,
) => <String, dynamic>{'pesan': instance.pesan, 'sesi': ?instance.sesi};
