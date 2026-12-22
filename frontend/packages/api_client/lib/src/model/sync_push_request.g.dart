// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_push_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SyncPushRequest _$SyncPushRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SyncPushRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['perangkat_id', 'item']);
      final val = SyncPushRequest(
        perangkatId: $checkedConvert('perangkat_id', (v) => v as String),
        item: $checkedConvert(
          'item',
          (v) => (v as List<dynamic>)
              .map(
                (e) => SyncPushRequestItemInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'perangkatId': 'perangkat_id'});

Map<String, dynamic> _$SyncPushRequestToJson(SyncPushRequest instance) =>
    <String, dynamic>{
      'perangkat_id': instance.perangkatId,
      'item': instance.item.map((e) => e.toJson()).toList(),
    };
