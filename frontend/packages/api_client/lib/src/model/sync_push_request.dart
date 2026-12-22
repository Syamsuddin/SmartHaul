//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/sync_push_request_item_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sync_push_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SyncPushRequest {
  /// Returns a new [SyncPushRequest] instance.
  SyncPushRequest({

    required  this.perangkatId,

    required  this.item,
  });

  @JsonKey(
    
    name: r'perangkat_id',
    required: true,
    includeIfNull: false,
  )


  final String perangkatId;



  @JsonKey(
    
    name: r'item',
    required: true,
    includeIfNull: false,
  )


  final List<SyncPushRequestItemInner> item;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SyncPushRequest &&
      other.perangkatId == perangkatId &&
      other.item == item;

    @override
    int get hashCode =>
        perangkatId.hashCode +
        item.hashCode;

  factory SyncPushRequest.fromJson(Map<String, dynamic> json) => _$SyncPushRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SyncPushRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

