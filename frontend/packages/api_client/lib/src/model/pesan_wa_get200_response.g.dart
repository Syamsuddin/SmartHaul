// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pesan_wa_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PesanWaGet200Response _$PesanWaGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PesanWaGet200Response', json, ($checkedConvert) {
  final val = PesanWaGet200Response(
    meta: $checkedConvert(
      'meta',
      (v) =>
          v == null ? null : PaginatedMeta.fromJson(v as Map<String, dynamic>),
    ),
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => PesanWa.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$PesanWaGet200ResponseToJson(
  PesanWaGet200Response instance,
) => <String, dynamic>{
  'meta': ?instance.meta?.toJson(),
  'data': ?instance.data?.map((e) => e.toJson()).toList(),
};
