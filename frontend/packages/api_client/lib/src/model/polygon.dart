//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'polygon.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Polygon {
  /// Returns a new [Polygon] instance.
  Polygon({

    required  this.type,

    required  this.coordinates,
  });

  @JsonKey(
    
    name: r'type',
    required: true,
    includeIfNull: false,
  )


  final PolygonTypeEnum type;



  @JsonKey(
    
    name: r'coordinates',
    required: true,
    includeIfNull: false,
  )


  final List<List<List<num>>> coordinates;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Polygon &&
      other.type == type &&
      other.coordinates == coordinates;

    @override
    int get hashCode =>
        type.hashCode +
        coordinates.hashCode;

  factory Polygon.fromJson(Map<String, dynamic> json) => _$PolygonFromJson(json);

  Map<String, dynamic> toJson() => _$PolygonToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum PolygonTypeEnum {
@JsonValue(r'Polygon')
polygon(r'Polygon');

const PolygonTypeEnum(this.value);

final String value;

@override
String toString() => value;
}


