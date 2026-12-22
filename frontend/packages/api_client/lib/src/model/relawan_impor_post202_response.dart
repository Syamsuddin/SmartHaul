//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/relawan_impor_post202_response_galat_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'relawan_impor_post202_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RelawanImporPost202Response {
  /// Returns a new [RelawanImporPost202Response] instance.
  RelawanImporPost202Response({

     this.diterima,

     this.ditolak,

     this.galat,
  });

  @JsonKey(
    
    name: r'diterima',
    required: false,
    includeIfNull: false,
  )


  final int? diterima;



  @JsonKey(
    
    name: r'ditolak',
    required: false,
    includeIfNull: false,
  )


  final int? ditolak;



  @JsonKey(
    
    name: r'galat',
    required: false,
    includeIfNull: false,
  )


  final List<RelawanImporPost202ResponseGalatInner>? galat;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RelawanImporPost202Response &&
      other.diterima == diterima &&
      other.ditolak == ditolak &&
      other.galat == galat;

    @override
    int get hashCode =>
        diterima.hashCode +
        ditolak.hashCode +
        galat.hashCode;

  factory RelawanImporPost202Response.fromJson(Map<String, dynamic> json) => _$RelawanImporPost202ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RelawanImporPost202ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

