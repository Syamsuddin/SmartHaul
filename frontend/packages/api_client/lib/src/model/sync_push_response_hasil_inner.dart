//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/isi_error.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sync_push_response_hasil_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SyncPushResponseHasilInner {
  /// Returns a new [SyncPushResponseHasilInner] instance.
  SyncPushResponseHasilInner({

     this.clientUuid,

     this.status,

     this.serverId,

     this.error,
  });

  @JsonKey(
    
    name: r'client_uuid',
    required: false,
    includeIfNull: false,
  )


  final String? clientUuid;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final SyncPushResponseHasilInnerStatusEnum? status;



  @JsonKey(
    
    name: r'server_id',
    required: false,
    includeIfNull: false,
  )


  final String? serverId;



  @JsonKey(
    
    name: r'error',
    required: false,
    includeIfNull: false,
  )


  final IsiError? error;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SyncPushResponseHasilInner &&
      other.clientUuid == clientUuid &&
      other.status == status &&
      other.serverId == serverId &&
      other.error == error;

    @override
    int get hashCode =>
        clientUuid.hashCode +
        status.hashCode +
        (serverId == null ? 0 : serverId.hashCode) +
        error.hashCode;

  factory SyncPushResponseHasilInner.fromJson(Map<String, dynamic> json) => _$SyncPushResponseHasilInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SyncPushResponseHasilInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum SyncPushResponseHasilInnerStatusEnum {
@JsonValue(r'diterima')
diterima(r'diterima'),
@JsonValue(r'duplikat')
duplikat(r'duplikat'),
@JsonValue(r'ditolak')
ditolak(r'ditolak');

const SyncPushResponseHasilInnerStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


