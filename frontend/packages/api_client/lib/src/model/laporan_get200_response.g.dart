// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laporan_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LaporanGet200Response _$LaporanGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('LaporanGet200Response', json, ($checkedConvert) {
  final val = LaporanGet200Response(
    meta: $checkedConvert(
      'meta',
      (v) =>
          v == null ? null : PaginatedMeta.fromJson(v as Map<String, dynamic>),
    ),
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Laporan.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$LaporanGet200ResponseToJson(
  LaporanGet200Response instance,
) => <String, dynamic>{
  'meta': ?instance.meta?.toJson(),
  'data': ?instance.data?.map((e) => e.toJson()).toList(),
};
