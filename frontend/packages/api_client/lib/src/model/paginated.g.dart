// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Paginated _$PaginatedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Paginated', json, ($checkedConvert) {
      final val = Paginated(
        meta: $checkedConvert(
          'meta',
          (v) => v == null
              ? null
              : PaginatedMeta.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PaginatedToJson(Paginated instance) => <String, dynamic>{
  'meta': ?instance.meta?.toJson(),
};
