// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_push_response_hasil_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SyncPushResponseHasilInner _$SyncPushResponseHasilInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SyncPushResponseHasilInner', json, ($checkedConvert) {
  final val = SyncPushResponseHasilInner(
    clientUuid: $checkedConvert('client_uuid', (v) => v as String?),
    status: $checkedConvert(
      'status',
      (v) =>
          $enumDecodeNullable(_$SyncPushResponseHasilInnerStatusEnumEnumMap, v),
    ),
    serverId: $checkedConvert('server_id', (v) => v as String?),
    error: $checkedConvert(
      'error',
      (v) => v == null ? null : IsiError.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
}, fieldKeyMap: const {'clientUuid': 'client_uuid', 'serverId': 'server_id'});

Map<String, dynamic> _$SyncPushResponseHasilInnerToJson(
  SyncPushResponseHasilInner instance,
) => <String, dynamic>{
  'client_uuid': ?instance.clientUuid,
  'status': ?_$SyncPushResponseHasilInnerStatusEnumEnumMap[instance.status],
  'server_id': ?instance.serverId,
  'error': ?instance.error?.toJson(),
};

const _$SyncPushResponseHasilInnerStatusEnumEnumMap = {
  SyncPushResponseHasilInnerStatusEnum.diterima: 'diterima',
  SyncPushResponseHasilInnerStatusEnum.duplikat: 'duplikat',
  SyncPushResponseHasilInnerStatusEnum.ditolak: 'ditolak',
};
