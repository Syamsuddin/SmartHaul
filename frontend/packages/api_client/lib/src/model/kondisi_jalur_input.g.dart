// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kondisi_jalur_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KondisiJalurInput _$KondisiJalurInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('KondisiJalurInput', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['status', 'client_uuid', 'waktu']);
      final val = KondisiJalurInput(
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$StatusJalurEnumMap, v),
        ),
        catatan: $checkedConvert('catatan', (v) => v as String?),
        clientUuid: $checkedConvert('client_uuid', (v) => v as String),
        waktu: $checkedConvert('waktu', (v) => DateTime.parse(v as String)),
      );
      return val;
    }, fieldKeyMap: const {'clientUuid': 'client_uuid'});

Map<String, dynamic> _$KondisiJalurInputToJson(KondisiJalurInput instance) =>
    <String, dynamic>{
      'status': _$StatusJalurEnumMap[instance.status]!,
      'catatan': ?instance.catatan,
      'client_uuid': instance.clientUuid,
      'waktu': instance.waktu.toIso8601String(),
    };

const _$StatusJalurEnumMap = {
  StatusJalur.lancar: 'lancar',
  StatusJalur.padat: 'padat',
  StatusJalur.macet: 'macet',
  StatusJalur.ditutup: 'ditutup',
};
