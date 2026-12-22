// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_ringkasan_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiRingkasanGet200Response _$AiRingkasanGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AiRingkasanGet200Response', json, ($checkedConvert) {
  final val = AiRingkasanGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => RingkasanAi.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$AiRingkasanGet200ResponseToJson(
  AiRingkasanGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
