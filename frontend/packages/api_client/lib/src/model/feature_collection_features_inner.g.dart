// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature_collection_features_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeatureCollectionFeaturesInner _$FeatureCollectionFeaturesInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FeatureCollectionFeaturesInner', json, ($checkedConvert) {
  final val = FeatureCollectionFeaturesInner(
    type: $checkedConvert('type', (v) => v as String?),
    geometry: $checkedConvert('geometry', (v) => v),
    properties: $checkedConvert(
      'properties',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
  );
  return val;
});

Map<String, dynamic> _$FeatureCollectionFeaturesInnerToJson(
  FeatureCollectionFeaturesInner instance,
) => <String, dynamic>{
  'type': ?instance.type,
  'geometry': ?instance.geometry,
  'properties': ?instance.properties,
};
