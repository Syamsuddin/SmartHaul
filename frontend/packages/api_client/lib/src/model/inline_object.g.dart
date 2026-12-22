// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inline_object.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InlineObject _$InlineObjectFromJson(Map<String, dynamic> json) =>
    $checkedCreate('InlineObject', json, ($checkedConvert) {
      final val = InlineObject(
        meta: $checkedConvert(
          'meta',
          (v) => v == null
              ? null
              : PaginatedMeta.fromJson(v as Map<String, dynamic>),
        ),
        data: $checkedConvert(
          'data',
          (v) => (v as List<dynamic>?)
              ?.map((e) => Organisasi.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$InlineObjectToJson(InlineObject instance) =>
    <String, dynamic>{
      'meta': ?instance.meta?.toJson(),
      'data': ?instance.data?.map((e) => e.toJson()).toList(),
    };
