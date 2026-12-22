// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_push_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SyncPushResponse _$SyncPushResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SyncPushResponse', json, ($checkedConvert) {
      final val = SyncPushResponse(
        hasil: $checkedConvert(
          'hasil',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) => SyncPushResponseHasilInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
        serverTime: $checkedConvert(
          'server_time',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'serverTime': 'server_time'});

Map<String, dynamic> _$SyncPushResponseToJson(SyncPushResponse instance) =>
    <String, dynamic>{
      'hasil': ?instance.hasil?.map((e) => e.toJson()).toList(),
      'server_time': ?instance.serverTime?.toIso8601String(),
    };
