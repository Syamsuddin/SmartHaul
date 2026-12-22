// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jalur_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JalurGet200Response _$JalurGet200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('JalurGet200Response', json, ($checkedConvert) {
      final val = JalurGet200Response(
        data: $checkedConvert(
          'data',
          (v) => (v as List<dynamic>?)
              ?.map((e) => Jalur.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$JalurGet200ResponseToJson(
  JalurGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
