// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snapshot_publik.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SnapshotPublik _$SnapshotPublikFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'SnapshotPublik',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['dibuat_at', 'haul']);
    final val = SnapshotPublik(
      dibuatAt: $checkedConvert(
        'dibuat_at',
        (v) => DateTime.parse(v as String),
      ),
      haul: $checkedConvert(
        'haul',
        (v) => SnapshotPublikHaul.fromJson(v as Map<String, dynamic>),
      ),
      zonaStiker: $checkedConvert(
        'zona_stiker',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => SnapshotPublikZonaStikerInner.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
      kantongParkir: $checkedConvert(
        'kantong_parkir',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => SnapshotPublikKantongParkirInner.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
      rute: $checkedConvert(
        'rute',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) =>
                  SnapshotPublikRuteInner.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      jalurDitutup: $checkedConvert(
        'jalur_ditutup',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => SnapshotPublikJalurDitutupInner.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
      titik: $checkedConvert(
        'titik',
        (v) => v == null
            ? null
            : FeatureCollection.fromJson(v as Map<String, dynamic>),
      ),
      pengumuman: $checkedConvert(
        'pengumuman',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => SnapshotPublikPengumumanInner.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
      tautan: $checkedConvert(
        'tautan',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) =>
                  SnapshotPublikTautanInner.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'dibuatAt': 'dibuat_at',
    'zonaStiker': 'zona_stiker',
    'kantongParkir': 'kantong_parkir',
    'jalurDitutup': 'jalur_ditutup',
  },
);

Map<String, dynamic> _$SnapshotPublikToJson(
  SnapshotPublik instance,
) => <String, dynamic>{
  'dibuat_at': instance.dibuatAt.toIso8601String(),
  'haul': instance.haul.toJson(),
  'zona_stiker': ?instance.zonaStiker?.map((e) => e.toJson()).toList(),
  'kantong_parkir': ?instance.kantongParkir?.map((e) => e.toJson()).toList(),
  'rute': ?instance.rute?.map((e) => e.toJson()).toList(),
  'jalur_ditutup': ?instance.jalurDitutup?.map((e) => e.toJson()).toList(),
  'titik': ?instance.titik?.toJson(),
  'pengumuman': ?instance.pengumuman?.map((e) => e.toJson()).toList(),
  'tautan': ?instance.tautan?.map((e) => e.toJson()).toList(),
};
