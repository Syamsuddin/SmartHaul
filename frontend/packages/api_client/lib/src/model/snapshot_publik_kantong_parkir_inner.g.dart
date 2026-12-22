// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snapshot_publik_kantong_parkir_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SnapshotPublikKantongParkirInner _$SnapshotPublikKantongParkirInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'SnapshotPublikKantongParkirInner',
  json,
  ($checkedConvert) {
    final val = SnapshotPublikKantongParkirInner(
      kode: $checkedConvert('kode', (v) => v as String?),
      nama: $checkedConvert('nama', (v) => v as String?),
      zonaStikerId: $checkedConvert('zona_stiker_id', (v) => v as String?),
      titik: $checkedConvert(
        'titik',
        (v) => v == null ? null : Point.fromJson(v as Map<String, dynamic>),
      ),
      jarakKm: $checkedConvert('jarak_km', (v) => v as num?),
      shuttle: $checkedConvert('shuttle', (v) => v as bool?),
      status: $checkedConvert(
        'status',
        (v) => $enumDecodeNullable(
          _$SnapshotPublikKantongParkirInnerStatusEnumEnumMap,
          v,
        ),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'zonaStikerId': 'zona_stiker_id', 'jarakKm': 'jarak_km'},
);

Map<String, dynamic> _$SnapshotPublikKantongParkirInnerToJson(
  SnapshotPublikKantongParkirInner instance,
) => <String, dynamic>{
  'kode': ?instance.kode,
  'nama': ?instance.nama,
  'zona_stiker_id': ?instance.zonaStikerId,
  'titik': ?instance.titik?.toJson(),
  'jarak_km': ?instance.jarakKm,
  'shuttle': ?instance.shuttle,
  'status':
      ?_$SnapshotPublikKantongParkirInnerStatusEnumEnumMap[instance.status],
};

const _$SnapshotPublikKantongParkirInnerStatusEnumEnumMap = {
  SnapshotPublikKantongParkirInnerStatusEnum.tersedia: 'tersedia',
  SnapshotPublikKantongParkirInnerStatusEnum.hampirPenuh: 'hampir_penuh',
  SnapshotPublikKantongParkirInnerStatusEnum.penuh: 'penuh',
};
