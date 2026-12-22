// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rute_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RuteGet200Response _$RuteGet200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RuteGet200Response', json, ($checkedConvert) {
      final val = RuteGet200Response(
        data: $checkedConvert(
          'data',
          (v) => (v as List<dynamic>?)
              ?.map((e) => Rute.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$RuteGet200ResponseToJson(RuteGet200Response instance) =>
    <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
