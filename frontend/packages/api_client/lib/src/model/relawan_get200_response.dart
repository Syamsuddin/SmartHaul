//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/relawan.dart';
import 'package:json_annotation/json_annotation.dart';

part 'relawan_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RelawanGet200Response {
  /// Returns a new [RelawanGet200Response] instance.
  RelawanGet200Response({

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


  final List<Relawan>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RelawanGet200Response &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory RelawanGet200Response.fromJson(Map<String, dynamic> json) => _$RelawanGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RelawanGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

