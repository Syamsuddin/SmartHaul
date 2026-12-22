//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/laporan.dart';
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:json_annotation/json_annotation.dart';

part 'laporan_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LaporanGet200Response {
  /// Returns a new [LaporanGet200Response] instance.
  LaporanGet200Response({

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


  final List<Laporan>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LaporanGet200Response &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory LaporanGet200Response.fromJson(Map<String, dynamic> json) => _$LaporanGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LaporanGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

