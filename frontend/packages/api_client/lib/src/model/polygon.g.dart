// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'polygon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Polygon _$PolygonFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Polygon', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['type', 'coordinates']);
      final val = Polygon(
        type: $checkedConvert(
          'type',
          (v) => $enumDecode(_$PolygonTypeEnumEnumMap, v),
        ),
        coordinates: $checkedConvert(
          'coordinates',
          (v) => (v as List<dynamic>)
              .map(
                (e) => (e as List<dynamic>)
                    .map(
                      (e) => (e as List<dynamic>).map((e) => e as num).toList(),
                    )
                    .toList(),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PolygonToJson(Polygon instance) => <String, dynamic>{
  'type': _$PolygonTypeEnumEnumMap[instance.type]!,
  'coordinates': instance.coordinates,
};

const _$PolygonTypeEnumEnumMap = {PolygonTypeEnum.polygon: 'Polygon'};
