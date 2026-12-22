// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prediksi_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrediksiGet200Response _$PrediksiGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PrediksiGet200Response', json, ($checkedConvert) {
  final val = PrediksiGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Prediksi.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$PrediksiGet200ResponseToJson(
  PrediksiGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
