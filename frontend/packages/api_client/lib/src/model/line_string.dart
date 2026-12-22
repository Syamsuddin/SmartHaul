//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'line_string.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LineString {
  /// Returns a new [LineString] instance.
  LineString({

    required  this.type,

    required  this.coordinates,
  });

  @JsonKey(
    
    name: r'type',
    required: true,
    includeIfNull: false,
  )


  final LineStringTypeEnum type;



  @JsonKey(
    
    name: r'coordinates',
    required: true,
    includeIfNull: false,
  )


  final List<List<num>> coordinates;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LineString &&
      other.type == type &&
      other.coordinates == coordinates;

    @override
    int get hashCode =>
        type.hashCode +
        coordinates.hashCode;

  factory LineString.fromJson(Map<String, dynamic> json) => _$LineStringFromJson(json);

  Map<String, dynamic> toJson() => _$LineStringToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum LineStringTypeEnum {
@JsonValue(r'LineString')
lineString(r'LineString');

const LineStringTypeEnum(this.value);

final String value;

@override
String toString() => value;
}


