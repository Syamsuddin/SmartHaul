// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_push_request_item_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SyncPushRequestItemInner _$SyncPushRequestItemInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SyncPushRequestItemInner', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['client_uuid', 'jenis', 'payload', 'waktu'],
  );
  final val = SyncPushRequestItemInner(
    clientUuid: $checkedConvert('client_uuid', (v) => v as String),
    jenis: $checkedConvert(
      'jenis',
      (v) => $enumDecode(_$SyncPushRequestItemInnerJenisEnumEnumMap, v),
    ),
    targetId: $checkedConvert('target_id', (v) => v as String?),
    payload: $checkedConvert(
      'payload',
      (v) =>
          (v as Map<String, dynamic>).map((k, e) => MapEntry(k, e as Object)),
    ),
    waktu: $checkedConvert('waktu', (v) => DateTime.parse(v as String)),
  );
  return val;
}, fieldKeyMap: const {'clientUuid': 'client_uuid', 'targetId': 'target_id'});

Map<String, dynamic> _$SyncPushRequestItemInnerToJson(
  SyncPushRequestItemInner instance,
) => <String, dynamic>{
  'client_uuid': instance.clientUuid,
  'jenis': _$SyncPushRequestItemInnerJenisEnumEnumMap[instance.jenis]!,
  'target_id': ?instance.targetId,
  'payload': instance.payload,
  'waktu': instance.waktu.toIso8601String(),
};

const _$SyncPushRequestItemInnerJenisEnumEnumMap = {
  SyncPushRequestItemInnerJenisEnum.mutasiParkir: 'mutasi_parkir',
  SyncPushRequestItemInnerJenisEnum.mutasiLogistik: 'mutasi_logistik',
  SyncPushRequestItemInnerJenisEnum.produksiDapur: 'produksi_dapur',
  SyncPushRequestItemInnerJenisEnum.kunjungan: 'kunjungan',
  SyncPushRequestItemInnerJenisEnum.kondisiJalur: 'kondisi_jalur',
  SyncPushRequestItemInnerJenisEnum.kondisiFasilitas: 'kondisi_fasilitas',
  SyncPushRequestItemInnerJenisEnum.laporan: 'laporan',
  SyncPushRequestItemInnerJenisEnum.checkin: 'checkin',
};
