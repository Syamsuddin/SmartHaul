//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/jalur.dart';
import 'package:json_annotation/json_annotation.dart';

part 'jalur_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class JalurGet200Response {
  /// Returns a new [JalurGet200Response] instance.
  JalurGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<Jalur>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is JalurGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory JalurGet200Response.fromJson(Map<String, dynamic> json) => _$JalurGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$JalurGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

