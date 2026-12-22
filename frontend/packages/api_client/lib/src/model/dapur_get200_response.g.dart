// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dapur_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DapurGet200Response _$DapurGet200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DapurGet200Response', json, ($checkedConvert) {
      final val = DapurGet200Response(
        data: $checkedConvert(
          'data',
          (v) => (v as List<dynamic>?)
              ?.map((e) => Dapur.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$DapurGet200ResponseToJson(
  DapurGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
