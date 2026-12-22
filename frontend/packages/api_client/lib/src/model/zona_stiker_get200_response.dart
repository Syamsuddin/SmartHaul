//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/zona_stiker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'zona_stiker_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ZonaStikerGet200Response {
  /// Returns a new [ZonaStikerGet200Response] instance.
  ZonaStikerGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<ZonaStiker>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ZonaStikerGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory ZonaStikerGet200Response.fromJson(Map<String, dynamic> json) => _$ZonaStikerGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ZonaStikerGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

