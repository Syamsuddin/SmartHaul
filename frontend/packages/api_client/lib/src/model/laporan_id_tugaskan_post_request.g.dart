// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laporan_id_tugaskan_post_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LaporanIdTugaskanPostRequest _$LaporanIdTugaskanPostRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('LaporanIdTugaskanPostRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['relawan_id']);
  final val = LaporanIdTugaskanPostRequest(
    relawanId: $checkedConvert('relawan_id', (v) => v as String),
    catatan: $checkedConvert('catatan', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'relawanId': 'relawan_id'});

Map<String, dynamic> _$LaporanIdTugaskanPostRequestToJson(
  LaporanIdTugaskanPostRequest instance,
) => <String, dynamic>{
  'relawan_id': instance.relawanId,
  'catatan': ?instance.catatan,
};
