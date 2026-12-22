//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/rekap_kendaraan.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rekap_kendaraan_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RekapKendaraanGet200Response {
  /// Returns a new [RekapKendaraanGet200Response] instance.
  RekapKendaraanGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<RekapKendaraan>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RekapKendaraanGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory RekapKendaraanGet200Response.fromJson(Map<String, dynamic> json) => _$RekapKendaraanGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RekapKendaraanGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

