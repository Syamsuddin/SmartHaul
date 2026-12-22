//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/dapur.dart';
import 'package:json_annotation/json_annotation.dart';

part 'dapur_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DapurGet200Response {
  /// Returns a new [DapurGet200Response] instance.
  DapurGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<Dapur>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DapurGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory DapurGet200Response.fromJson(Map<String, dynamic> json) => _$DapurGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DapurGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

