//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/haul.dart';
import 'package:json_annotation/json_annotation.dart';

part 'haul_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class HaulGet200Response {
  /// Returns a new [HaulGet200Response] instance.
  HaulGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<Haul>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is HaulGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory HaulGet200Response.fromJson(Map<String, dynamic> json) => _$HaulGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HaulGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

