// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedMeta _$PaginatedMetaFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PaginatedMeta', json, ($checkedConvert) {
      final val = PaginatedMeta(
        page: $checkedConvert('page', (v) => (v as num?)?.toInt()),
        perPage: $checkedConvert('per_page', (v) => (v as num?)?.toInt()),
        total: $checkedConvert('total', (v) => (v as num?)?.toInt()),
      );
      return val;
    }, fieldKeyMap: const {'perPage': 'per_page'});

Map<String, dynamic> _$PaginatedMetaToJson(PaginatedMeta instance) =>
    <String, dynamic>{
      'page': ?instance.page,
      'per_page': ?instance.perPage,
      'total': ?instance.total,
    };
