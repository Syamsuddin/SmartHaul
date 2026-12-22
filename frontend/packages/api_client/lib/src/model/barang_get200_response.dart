//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/barang.dart';
import 'package:json_annotation/json_annotation.dart';

part 'barang_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BarangGet200Response {
  /// Returns a new [BarangGet200Response] instance.
  BarangGet200Response({

     this.meta,

     this.data,
  });

  @JsonKey(
    
    name: r'meta',
    required: false,
    includeIfNull: false,
  )


  final PaginatedMeta? meta;



  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<Barang>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BarangGet200Response &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory BarangGet200Response.fromJson(Map<String, dynamic> json) => _$BarangGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BarangGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

