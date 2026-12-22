// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature_collection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeatureCollection _$FeatureCollectionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FeatureCollection', json, ($checkedConvert) {
      final val = FeatureCollection(
        type: $checkedConvert(
          'type',
          (v) => $enumDecodeNullable(_$FeatureCollectionTypeEnumEnumMap, v),
        ),
        features: $checkedConvert(
          'features',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) => FeatureCollectionFeaturesInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$FeatureCollectionToJson(FeatureCollection instance) =>
    <String, dynamic>{
      'type': ?_$FeatureCollectionTypeEnumEnumMap[instance.type],
      'features': ?instance.features?.map((e) => e.toJson()).toList(),
    };

const _$FeatureCollectionTypeEnumEnumMap = {
  FeatureCollectionTypeEnum.featureCollection: 'FeatureCollection',
};
