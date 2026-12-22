// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Point _$PointFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Point', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['type', 'coordinates']);
      final val = Point(
        type: $checkedConvert(
          'type',
          (v) => $enumDecode(_$PointTypeEnumEnumMap, v),
        ),
        coordinates: $checkedConvert(
          'coordinates',
          (v) => (v as List<dynamic>).map((e) => e as num).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PointToJson(Point instance) => <String, dynamic>{
  'type': _$PointTypeEnumEnumMap[instance.type]!,
  'coordinates': instance.coordinates,
};

const _$PointTypeEnumEnumMap = {PointTypeEnum.point: 'Point'};
