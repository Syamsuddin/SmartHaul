//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/pesan_wa.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pesan_wa_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PesanWaGet200Response {
  /// Returns a new [PesanWaGet200Response] instance.
  PesanWaGet200Response({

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


  final List<PesanWa>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PesanWaGet200Response &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory PesanWaGet200Response.fromJson(Map<String, dynamic> json) => _$PesanWaGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PesanWaGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

