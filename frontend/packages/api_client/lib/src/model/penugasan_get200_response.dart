//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/penugasan.dart';
import 'package:json_annotation/json_annotation.dart';

part 'penugasan_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PenugasanGet200Response {
  /// Returns a new [PenugasanGet200Response] instance.
  PenugasanGet200Response({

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


  final List<Penugasan>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PenugasanGet200Response &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory PenugasanGet200Response.fromJson(Map<String, dynamic> json) => _$PenugasanGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PenugasanGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

