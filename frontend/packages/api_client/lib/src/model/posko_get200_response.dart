//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/posko.dart';
import 'package:json_annotation/json_annotation.dart';

part 'posko_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PoskoGet200Response {
  /// Returns a new [PoskoGet200Response] instance.
  PoskoGet200Response({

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


  final List<Posko>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PoskoGet200Response &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory PoskoGet200Response.fromJson(Map<String, dynamic> json) => _$PoskoGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PoskoGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

