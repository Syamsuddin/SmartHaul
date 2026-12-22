// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zona_koordinasi_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ZonaKoordinasiGet200Response _$ZonaKoordinasiGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ZonaKoordinasiGet200Response', json, ($checkedConvert) {
  final val = ZonaKoordinasiGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => ZonaKoordinasi.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$ZonaKoordinasiGet200ResponseToJson(
  ZonaKoordinasiGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
