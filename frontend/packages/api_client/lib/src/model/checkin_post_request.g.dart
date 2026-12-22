// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkin_post_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckinPostRequest _$CheckinPostRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'CheckinPostRequest',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['qr_token', 'client_uuid', 'waktu'],
        );
        final val = CheckinPostRequest(
          qrToken: $checkedConvert('qr_token', (v) => v as String),
          penugasanId: $checkedConvert('penugasan_id', (v) => v as String?),
          clientUuid: $checkedConvert('client_uuid', (v) => v as String),
          waktu: $checkedConvert('waktu', (v) => DateTime.parse(v as String)),
          lat: $checkedConvert('lat', (v) => v as num?),
          lng: $checkedConvert('lng', (v) => v as num?),
        );
        return val;
      },
      fieldKeyMap: const {
        'qrToken': 'qr_token',
        'penugasanId': 'penugasan_id',
        'clientUuid': 'client_uuid',
      },
    );

Map<String, dynamic> _$CheckinPostRequestToJson(CheckinPostRequest instance) =>
    <String, dynamic>{
      'qr_token': instance.qrToken,
      'penugasan_id': ?instance.penugasanId,
      'client_uuid': instance.clientUuid,
      'waktu': instance.waktu.toIso8601String(),
      'lat': ?instance.lat,
      'lng': ?instance.lng,
    };
