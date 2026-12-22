// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kantong_parkir_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KantongParkirGet200Response _$KantongParkirGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('KantongParkirGet200Response', json, ($checkedConvert) {
  final val = KantongParkirGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => KantongParkir.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$KantongParkirGet200ResponseToJson(
  KantongParkirGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
