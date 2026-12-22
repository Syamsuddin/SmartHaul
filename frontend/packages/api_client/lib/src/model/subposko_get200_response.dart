//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/subposko.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subposko_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubposkoGet200Response {
  /// Returns a new [SubposkoGet200Response] instance.
  SubposkoGet200Response({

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


  final List<Subposko>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubposkoGet200Response &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory SubposkoGet200Response.fromJson(Map<String, dynamic> json) => _$SubposkoGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SubposkoGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

