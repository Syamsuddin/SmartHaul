//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/rute_id_jalur_put_request_jalur_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rute_id_jalur_put_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RuteIdJalurPutRequest {
  /// Returns a new [RuteIdJalurPutRequest] instance.
  RuteIdJalurPutRequest({

    required  this.jalur,
  });

  @JsonKey(
    
    name: r'jalur',
    required: true,
    includeIfNull: false,
  )


  final List<RuteIdJalurPutRequestJalurInner> jalur;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RuteIdJalurPutRequest &&
      other.jalur == jalur;

    @override
    int get hashCode =>
        jalur.hashCode;

  factory RuteIdJalurPutRequest.fromJson(Map<String, dynamic> json) => _$RuteIdJalurPutRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RuteIdJalurPutRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

