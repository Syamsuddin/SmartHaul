//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/pengumuman.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pengumuman_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PengumumanGet200Response {
  /// Returns a new [PengumumanGet200Response] instance.
  PengumumanGet200Response({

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


  final List<Pengumuman>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PengumumanGet200Response &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory PengumumanGet200Response.fromJson(Map<String, dynamic> json) => _$PengumumanGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PengumumanGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

