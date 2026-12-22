//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/mutasi_logistik.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mutasi_logistik_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MutasiLogistikGet200Response {
  /// Returns a new [MutasiLogistikGet200Response] instance.
  MutasiLogistikGet200Response({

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


  final List<MutasiLogistik>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MutasiLogistikGet200Response &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory MutasiLogistikGet200Response.fromJson(Map<String, dynamic> json) => _$MutasiLogistikGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MutasiLogistikGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

