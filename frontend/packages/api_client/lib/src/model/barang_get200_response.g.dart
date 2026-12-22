// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'barang_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BarangGet200Response _$BarangGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BarangGet200Response', json, ($checkedConvert) {
  final val = BarangGet200Response(
    meta: $checkedConvert(
      'meta',
      (v) =>
          v == null ? null : PaginatedMeta.fromJson(v as Map<String, dynamic>),
    ),
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Barang.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$BarangGet200ResponseToJson(
  BarangGet200Response instance,
) => <String, dynamic>{
  'meta': ?instance.meta?.toJson(),
  'data': ?instance.data?.map((e) => e.toJson()).toList(),
};
