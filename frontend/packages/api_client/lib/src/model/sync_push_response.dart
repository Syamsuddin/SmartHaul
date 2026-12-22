//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/sync_push_response_hasil_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sync_push_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SyncPushResponse {
  /// Returns a new [SyncPushResponse] instance.
  SyncPushResponse({

     this.hasil,

     this.serverTime,
  });

  @JsonKey(
    
    name: r'hasil',
    required: false,
    includeIfNull: false,
  )


  final List<SyncPushResponseHasilInner>? hasil;



  @JsonKey(
    
    name: r'server_time',
    required: false,
    includeIfNull: false,
  )


  final DateTime? serverTime;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SyncPushResponse &&
      other.hasil == hasil &&
      other.serverTime == serverTime;

    @override
    int get hashCode =>
        hasil.hashCode +
        serverTime.hashCode;

  factory SyncPushResponse.fromJson(Map<String, dynamic> json) => _$SyncPushResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SyncPushResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

