// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subposko_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubposkoGet200Response _$SubposkoGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SubposkoGet200Response', json, ($checkedConvert) {
  final val = SubposkoGet200Response(
    meta: $checkedConvert(
      'meta',
      (v) =>
          v == null ? null : PaginatedMeta.fromJson(v as Map<String, dynamic>),
    ),
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Subposko.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$SubposkoGet200ResponseToJson(
  SubposkoGet200Response instance,
) => <String, dynamic>{
  'meta': ?instance.meta?.toJson(),
  'data': ?instance.data?.map((e) => e.toJson()).toList(),
};
