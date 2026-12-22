// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_historis_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DataHistorisGet200Response _$DataHistorisGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DataHistorisGet200Response', json, ($checkedConvert) {
  final val = DataHistorisGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => DataHistoris.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$DataHistorisGet200ResponseToJson(
  DataHistorisGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
