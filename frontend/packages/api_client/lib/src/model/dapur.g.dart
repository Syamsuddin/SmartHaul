// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dapur.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Dapur _$DapurFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Dapur',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['id', 'nama', 'kapasitas_porsi']);
    final val = Dapur(
      id: $checkedConvert('id', (v) => v as String),
      haulId: $checkedConvert('haul_id', (v) => v as String?),
      organisasiId: $checkedConvert('organisasi_id', (v) => v as String?),
      nama: $checkedConvert('nama', (v) => v as String),
      geom: $checkedConvert(
        'geom',
        (v) => v == null ? null : Point.fromJson(v as Map<String, dynamic>),
      ),
      kapasitasPorsi: $checkedConvert(
        'kapasitas_porsi',
        (v) => (v as num).toInt(),
      ),
      jamBuka: $checkedConvert('jam_buka', (v) => v as String?),
      porsiMasakHariIni: $checkedConvert(
        'porsi_masak_hari_ini',
        (v) => (v as num?)?.toInt(),
      ),
      porsiSalurHariIni: $checkedConvert(
        'porsi_salur_hari_ini',
        (v) => (v as num?)?.toInt(),
      ),
      aktif: $checkedConvert('aktif', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'haulId': 'haul_id',
    'organisasiId': 'organisasi_id',
    'kapasitasPorsi': 'kapasitas_porsi',
    'jamBuka': 'jam_buka',
    'porsiMasakHariIni': 'porsi_masak_hari_ini',
    'porsiSalurHariIni': 'porsi_salur_hari_ini',
  },
);

Map<String, dynamic> _$DapurToJson(Dapur instance) => <String, dynamic>{
  'id': instance.id,
  'haul_id': ?instance.haulId,
  'organisasi_id': ?instance.organisasiId,
  'nama': instance.nama,
  'geom': ?instance.geom?.toJson(),
  'kapasitas_porsi': instance.kapasitasPorsi,
  'jam_buka': ?instance.jamBuka,
  'porsi_masak_hari_ini': ?instance.porsiMasakHariIni,
  'porsi_salur_hari_ini': ?instance.porsiSalurHariIni,
  'aktif': ?instance.aktif,
};
