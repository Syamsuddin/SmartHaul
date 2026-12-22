// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pengumuman_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PengumumanGet200Response _$PengumumanGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PengumumanGet200Response', json, ($checkedConvert) {
  final val = PengumumanGet200Response(
    meta: $checkedConvert(
      'meta',
      (v) =>
          v == null ? null : PaginatedMeta.fromJson(v as Map<String, dynamic>),
    ),
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Pengumuman.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$PengumumanGet200ResponseToJson(
  PengumumanGet200Response instance,
) => <String, dynamic>{
  'meta': ?instance.meta?.toJson(),
  'data': ?instance.data?.map((e) => e.toJson()).toList(),
};
