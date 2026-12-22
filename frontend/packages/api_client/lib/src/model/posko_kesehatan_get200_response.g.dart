// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posko_kesehatan_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PoskoKesehatanGet200Response _$PoskoKesehatanGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PoskoKesehatanGet200Response', json, ($checkedConvert) {
  final val = PoskoKesehatanGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => PoskoKesehatan.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$PoskoKesehatanGet200ResponseToJson(
  PoskoKesehatanGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
