// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relawan_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelawanGet200Response _$RelawanGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RelawanGet200Response', json, ($checkedConvert) {
  final val = RelawanGet200Response(
    meta: $checkedConvert(
      'meta',
      (v) =>
          v == null ? null : PaginatedMeta.fromJson(v as Map<String, dynamic>),
    ),
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Relawan.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$RelawanGet200ResponseToJson(
  RelawanGet200Response instance,
) => <String, dynamic>{
  'meta': ?instance.meta?.toJson(),
  'data': ?instance.data?.map((e) => e.toJson()).toList(),
};
