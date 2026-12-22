// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zona_stiker_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZonaStikerGet200Response _$ZonaStikerGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ZonaStikerGet200Response', json, ($checkedConvert) {
  final val = ZonaStikerGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => ZonaStiker.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$ZonaStikerGet200ResponseToJson(
  ZonaStikerGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
