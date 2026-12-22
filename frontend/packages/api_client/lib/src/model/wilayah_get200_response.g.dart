// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wilayah_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WilayahGet200Response _$WilayahGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WilayahGet200Response', json, ($checkedConvert) {
  final val = WilayahGet200Response(
    kecamatan: $checkedConvert(
      'kecamatan',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Wilayah.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    desa: $checkedConvert(
      'desa',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Wilayah.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$WilayahGet200ResponseToJson(
  WilayahGet200Response instance,
) => <String, dynamic>{
  'kecamatan': ?instance.kecamatan?.map((e) => e.toJson()).toList(),
  'desa': ?instance.desa?.map((e) => e.toJson()).toList(),
};
