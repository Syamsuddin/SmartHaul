//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'feature_collection_features_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FeatureCollectionFeaturesInner {
  /// Returns a new [FeatureCollectionFeaturesInner] instance.
  FeatureCollectionFeaturesInner({

     this.type,

     this.geometry,

     this.properties,
  });

  @JsonKey(
    
    name: r'type',
    required: false,
    includeIfNull: false,
  )


  final String? type;



  @JsonKey(
    
    name: r'geometry',
    required: false,
    includeIfNull: false,
  )


  final Object? geometry;



  @JsonKey(
    
    name: r'properties',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? properties;





    @override
    bool operator ==(Object other) => identical(this, other) || other is FeatureCollectionFeaturesInner &&
      other.type == type &&
      other.geometry == geometry &&
      other.properties == properties;

    @override
    int get hashCode =>
        type.hashCode +
        geometry.hashCode +
        properties.hashCode;

  factory FeatureCollectionFeaturesInner.fromJson(Map<String, dynamic> json) => _$FeatureCollectionFeaturesInnerFromJson(json);

  Map<String, dynamic> toJson() => _$FeatureCollectionFeaturesInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

