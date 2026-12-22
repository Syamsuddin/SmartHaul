// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posko_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PoskoGet200Response _$PoskoGet200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PoskoGet200Response', json, ($checkedConvert) {
      final val = PoskoGet200Response(
        meta: $checkedConvert(
          'meta',
          (v) => v == null
              ? null
              : PaginatedMeta.fromJson(v as Map<String, dynamic>),
        ),
        data: $checkedConvert(
          'data',
          (v) => (v as List<dynamic>?)
              ?.map((e) => Posko.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PoskoGet200ResponseToJson(
  PoskoGet200Response instance,
) => <String, dynamic>{
  'meta': ?instance.meta?.toJson(),
  'data': ?instance.data?.map((e) => e.toJson()).toList(),
};
