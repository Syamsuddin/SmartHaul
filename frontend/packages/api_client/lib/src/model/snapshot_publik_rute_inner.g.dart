// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snapshot_publik_rute_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SnapshotPublikRuteInner _$SnapshotPublikRuteInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'SnapshotPublikRuteInner',
  json,
  ($checkedConvert) {
    final val = SnapshotPublikRuteInner(
      fase: $checkedConvert(
        'fase',
        (v) => $enumDecodeNullable(_$FaseEnumMap, v),
      ),
      zonaStikerId: $checkedConvert('zona_stiker_id', (v) => v as String?),
      nama: $checkedConvert('nama', (v) => v as String?),
      geom: $checkedConvert(
        'geom',
        (v) =>
            v == null ? null : LineString.fromJson(v as Map<String, dynamic>),
      ),
      kpTujuan: $checkedConvert(
        'kp_tujuan',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'zonaStikerId': 'zona_stiker_id',
    'kpTujuan': 'kp_tujuan',
  },
);

Map<String, dynamic> _$SnapshotPublikRuteInnerToJson(
  SnapshotPublikRuteInner instance,
) => <String, dynamic>{
  'fase': ?_$FaseEnumMap[instance.fase],
  'zona_stiker_id': ?instance.zonaStikerId,
  'nama': ?instance.nama,
  'geom': ?instance.geom?.toJson(),
  'kp_tujuan': ?instance.kpTujuan,
};

const _$FaseEnumMap = {
  Fase.kedatangan: 'kedatangan',
  Fase.kepulangan: 'kepulangan',
};
