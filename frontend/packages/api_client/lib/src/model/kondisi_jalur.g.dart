// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kondisi_jalur.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KondisiJalur _$KondisiJalurFromJson(Map<String, dynamic> json) =>
    $checkedCreate('KondisiJalur', json, ($checkedConvert) {
      final val = KondisiJalur(
        id: $checkedConvert('id', (v) => v as String?),
        jalurId: $checkedConvert('jalur_id', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(_$StatusJalurEnumMap, v),
        ),
        catatan: $checkedConvert('catatan', (v) => v as String?),
        waktu: $checkedConvert(
          'waktu',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        penggunaId: $checkedConvert('pengguna_id', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'jalurId': 'jalur_id', 'penggunaId': 'pengguna_id'});

Map<String, dynamic> _$KondisiJalurToJson(KondisiJalur instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'jalur_id': ?instance.jalurId,
      'status': ?_$StatusJalurEnumMap[instance.status],
      'catatan': ?instance.catatan,
      'waktu': ?instance.waktu?.toIso8601String(),
      'pengguna_id': ?instance.penggunaId,
    };

const _$StatusJalurEnumMap = {
  StatusJalur.lancar: 'lancar',
  StatusJalur.padat: 'padat',
  StatusJalur.macet: 'macet',
  StatusJalur.ditutup: 'ditutup',
};
