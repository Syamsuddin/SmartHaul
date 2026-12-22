// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fasilitas_kebersihan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FasilitasKebersihan _$FasilitasKebersihanFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'FasilitasKebersihan',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['id', 'jenis', 'nama', 'geom', 'kondisi'],
        );
        final val = FasilitasKebersihan(
          id: $checkedConvert('id', (v) => v as String),
          haulId: $checkedConvert('haul_id', (v) => v as String?),
          jenis: $checkedConvert(
            'jenis',
            (v) => $enumDecode(_$JenisFasilitasEnumMap, v),
          ),
          nama: $checkedConvert('nama', (v) => v as String),
          geom: $checkedConvert(
            'geom',
            (v) => Point.fromJson(v as Map<String, dynamic>),
          ),
          kondisi: $checkedConvert(
            'kondisi',
            (v) => $enumDecode(_$KondisiFasilitasEnumMap, v),
          ),
          diperbaruiAt: $checkedConvert(
            'diperbarui_at',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          aktif: $checkedConvert('aktif', (v) => v as bool?),
        );
        return val;
      },
      fieldKeyMap: const {'haulId': 'haul_id', 'diperbaruiAt': 'diperbarui_at'},
    );

Map<String, dynamic> _$FasilitasKebersihanToJson(
  FasilitasKebersihan instance,
) => <String, dynamic>{
  'id': instance.id,
  'haul_id': ?instance.haulId,
  'jenis': _$JenisFasilitasEnumMap[instance.jenis]!,
  'nama': instance.nama,
  'geom': instance.geom.toJson(),
  'kondisi': _$KondisiFasilitasEnumMap[instance.kondisi]!,
  'diperbarui_at': ?instance.diperbaruiAt?.toIso8601String(),
  'aktif': ?instance.aktif,
};

const _$JenisFasilitasEnumMap = {
  JenisFasilitas.toilet: 'toilet',
  JenisFasilitas.airWudhu: 'air_wudhu',
  JenisFasilitas.tps: 'tps',
};

const _$KondisiFasilitasEnumMap = {
  KondisiFasilitas.baik: 'baik',
  KondisiFasilitas.perluPerhatian: 'perlu_perhatian',
  KondisiFasilitas.rusak: 'rusak',
  KondisiFasilitas.penuh: 'penuh',
};
