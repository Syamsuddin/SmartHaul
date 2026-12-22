//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/wilayah.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wilayah_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WilayahGet200Response {
  /// Returns a new [WilayahGet200Response] instance.
  WilayahGet200Response({

     this.kecamatan,

     this.desa,
  });

  @JsonKey(
    
    name: r'kecamatan',
    required: false,
    includeIfNull: false,
  )


  final List<Wilayah>? kecamatan;



  @JsonKey(
    
    name: r'desa',
    required: false,
    includeIfNull: false,
  )


  final List<Wilayah>? desa;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WilayahGet200Response &&
      other.kecamatan == kecamatan &&
      other.desa == desa;

    @override
    int get hashCode =>
        kecamatan.hashCode +
        desa.hashCode;

  factory WilayahGet200Response.fromJson(Map<String, dynamic> json) => _$WilayahGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$WilayahGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

