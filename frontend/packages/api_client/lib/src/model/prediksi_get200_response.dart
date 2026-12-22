//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/prediksi.dart';
import 'package:json_annotation/json_annotation.dart';

part 'prediksi_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PrediksiGet200Response {
  /// Returns a new [PrediksiGet200Response] instance.
  PrediksiGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<Prediksi>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PrediksiGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory PrediksiGet200Response.fromJson(Map<String, dynamic> json) => _$PrediksiGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PrediksiGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

