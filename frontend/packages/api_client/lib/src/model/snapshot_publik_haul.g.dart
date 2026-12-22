// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snapshot_publik_haul.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SnapshotPublikHaul _$SnapshotPublikHaulFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'SnapshotPublikHaul',
      json,
      ($checkedConvert) {
        final val = SnapshotPublikHaul(
          ke: $checkedConvert('ke', (v) => (v as num?)?.toInt()),
          nama: $checkedConvert('nama', (v) => v as String?),
          tanggalPuncak: $checkedConvert(
            'tanggal_puncak',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          faseAktif: $checkedConvert(
            'fase_aktif',
            (v) => $enumDecodeNullable(_$FaseEnumMap, v),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'tanggalPuncak': 'tanggal_puncak',
        'faseAktif': 'fase_aktif',
      },
    );

Map<String, dynamic> _$SnapshotPublikHaulToJson(SnapshotPublikHaul instance) =>
    <String, dynamic>{
      'ke': ?instance.ke,
      'nama': ?instance.nama,
      'tanggal_puncak': ?instance.tanggalPuncak?.toIso8601String(),
      'fase_aktif': ?_$FaseEnumMap[instance.faseAktif],
    };

const _$FaseEnumMap = {
  Fase.kedatangan: 'kedatangan',
  Fase.kepulangan: 'kepulangan',
};
