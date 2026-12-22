// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'penugasan_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PenugasanGet200Response _$PenugasanGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PenugasanGet200Response', json, ($checkedConvert) {
  final val = PenugasanGet200Response(
    meta: $checkedConvert(
      'meta',
      (v) =>
          v == null ? null : PaginatedMeta.fromJson(v as Map<String, dynamic>),
    ),
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Penugasan.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$PenugasanGet200ResponseToJson(
  PenugasanGet200Response instance,
) => <String, dynamic>{
  'meta': ?instance.meta?.toJson(),
  'data': ?instance.data?.map((e) => e.toJson()).toList(),
};
