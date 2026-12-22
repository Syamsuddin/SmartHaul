// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inline_object1.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InlineObject1 _$InlineObject1FromJson(Map<String, dynamic> json) =>
    $checkedCreate('InlineObject1', json, ($checkedConvert) {
      final val = InlineObject1(
        meta: $checkedConvert(
          'meta',
          (v) => v == null
              ? null
              : PaginatedMeta.fromJson(v as Map<String, dynamic>),
        ),
        data: $checkedConvert(
          'data',
          (v) => (v as List<dynamic>?)
              ?.map((e) => Pengguna.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$InlineObject1ToJson(InlineObject1 instance) =>
    <String, dynamic>{
      'meta': ?instance.meta?.toJson(),
      'data': ?instance.data?.map((e) => e.toJson()).toList(),
    };
