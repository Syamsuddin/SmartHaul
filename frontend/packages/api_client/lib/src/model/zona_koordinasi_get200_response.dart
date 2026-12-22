//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/zona_koordinasi.dart';
import 'package:json_annotation/json_annotation.dart';

part 'zona_koordinasi_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ZonaKoordinasiGet200Response {
  /// Returns a new [ZonaKoordinasiGet200Response] instance.
  ZonaKoordinasiGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<ZonaKoordinasi>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ZonaKoordinasiGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory ZonaKoordinasiGet200Response.fromJson(Map<String, dynamic> json) => _$ZonaKoordinasiGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ZonaKoordinasiGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

