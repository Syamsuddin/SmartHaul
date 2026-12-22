//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/rute.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rute_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RuteGet200Response {
  /// Returns a new [RuteGet200Response] instance.
  RuteGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<Rute>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RuteGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory RuteGet200Response.fromJson(Map<String, dynamic> json) => _$RuteGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RuteGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

