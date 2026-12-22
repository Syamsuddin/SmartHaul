//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/persimpangan.dart';
import 'package:json_annotation/json_annotation.dart';

part 'persimpangan_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PersimpanganGet200Response {
  /// Returns a new [PersimpanganGet200Response] instance.
  PersimpanganGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<Persimpangan>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PersimpanganGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory PersimpanganGet200Response.fromJson(Map<String, dynamic> json) => _$PersimpanganGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PersimpanganGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

