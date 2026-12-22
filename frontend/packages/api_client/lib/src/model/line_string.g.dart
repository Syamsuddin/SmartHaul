// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'line_string.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LineString _$LineStringFromJson(Map<String, dynamic> json) =>
    $checkedCreate('LineString', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['type', 'coordinates']);
      final val = LineString(
        type: $checkedConvert(
          'type',
          (v) => $enumDecode(_$LineStringTypeEnumEnumMap, v),
        ),
        coordinates: $checkedConvert(
          'coordinates',
          (v) => (v as List<dynamic>)
              .map((e) => (e as List<dynamic>).map((e) => e as num).toList())
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$LineStringToJson(LineString instance) =>
    <String, dynamic>{
      'type': _$LineStringTypeEnumEnumMap[instance.type]!,
      'coordinates': instance.coordinates,
    };

const _$LineStringTypeEnumEnumMap = {
  LineStringTypeEnum.lineString: 'LineString',
};
