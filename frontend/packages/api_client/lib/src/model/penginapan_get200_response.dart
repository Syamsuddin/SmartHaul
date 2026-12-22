//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/penginapan.dart';
import 'package:json_annotation/json_annotation.dart';

part 'penginapan_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PenginapanGet200Response {
  /// Returns a new [PenginapanGet200Response] instance.
  PenginapanGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<Penginapan>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PenginapanGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory PenginapanGet200Response.fromJson(Map<String, dynamic> json) => _$PenginapanGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PenginapanGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

