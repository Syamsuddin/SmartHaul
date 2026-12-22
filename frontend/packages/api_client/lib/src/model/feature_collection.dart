//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/feature_collection_features_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'feature_collection.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FeatureCollection {
  /// Returns a new [FeatureCollection] instance.
  FeatureCollection({

     this.type,

     this.features,
  });

  @JsonKey(
    
    name: r'type',
    required: false,
    includeIfNull: false,
  )


  final FeatureCollectionTypeEnum? type;



  @JsonKey(
    
    name: r'features',
    required: false,
    includeIfNull: false,
  )


  final List<FeatureCollectionFeaturesInner>? features;





    @override
    bool operator ==(Object other) => identical(this, other) || other is FeatureCollection &&
      other.type == type &&
      other.features == features;

    @override
    int get hashCode =>
        type.hashCode +
        features.hashCode;

  factory FeatureCollection.fromJson(Map<String, dynamic> json) => _$FeatureCollectionFromJson(json);

  Map<String, dynamic> toJson() => _$FeatureCollectionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum FeatureCollectionTypeEnum {
@JsonValue(r'FeatureCollection')
featureCollection(r'FeatureCollection');

const FeatureCollectionTypeEnum(this.value);

final String value;

@override
String toString() => value;
}


