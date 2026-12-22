//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/fasilitas_kebersihan.dart';
import 'package:json_annotation/json_annotation.dart';

part 'fasilitas_kebersihan_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FasilitasKebersihanGet200Response {
  /// Returns a new [FasilitasKebersihanGet200Response] instance.
  FasilitasKebersihanGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<FasilitasKebersihan>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is FasilitasKebersihanGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory FasilitasKebersihanGet200Response.fromJson(Map<String, dynamic> json) => _$FasilitasKebersihanGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FasilitasKebersihanGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

