//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/kantong_parkir.dart';
import 'package:json_annotation/json_annotation.dart';

part 'kantong_parkir_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class KantongParkirGet200Response {
  /// Returns a new [KantongParkirGet200Response] instance.
  KantongParkirGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<KantongParkir>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is KantongParkirGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory KantongParkirGet200Response.fromJson(Map<String, dynamic> json) => _$KantongParkirGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$KantongParkirGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

