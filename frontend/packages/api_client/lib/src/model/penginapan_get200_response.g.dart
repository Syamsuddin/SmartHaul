// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'penginapan_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PenginapanGet200Response _$PenginapanGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PenginapanGet200Response', json, ($checkedConvert) {
  final val = PenginapanGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Penginapan.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$PenginapanGet200ResponseToJson(
  PenginapanGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
