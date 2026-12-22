// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'haul_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HaulGet200Response _$HaulGet200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('HaulGet200Response', json, ($checkedConvert) {
      final val = HaulGet200Response(
        data: $checkedConvert(
          'data',
          (v) => (v as List<dynamic>?)
              ?.map((e) => Haul.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$HaulGet200ResponseToJson(HaulGet200Response instance) =>
    <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
