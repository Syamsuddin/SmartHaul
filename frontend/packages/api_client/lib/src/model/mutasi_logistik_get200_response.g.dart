// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mutasi_logistik_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MutasiLogistikGet200Response _$MutasiLogistikGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MutasiLogistikGet200Response', json, ($checkedConvert) {
  final val = MutasiLogistikGet200Response(
    meta: $checkedConvert(
      'meta',
      (v) =>
          v == null ? null : PaginatedMeta.fromJson(v as Map<String, dynamic>),
    ),
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => MutasiLogistik.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MutasiLogistikGet200ResponseToJson(
  MutasiLogistikGet200Response instance,
) => <String, dynamic>{
  'meta': ?instance.meta?.toJson(),
  'data': ?instance.data?.map((e) => e.toJson()).toList(),
};
