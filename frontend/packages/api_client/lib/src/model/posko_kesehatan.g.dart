// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posko_kesehatan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PoskoKesehatan _$PoskoKesehatanFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PoskoKesehatan',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['id', 'nama', 'geom']);
        final val = PoskoKesehatan(
          id: $checkedConvert('id', (v) => v as String),
          haulId: $checkedConvert('haul_id', (v) => v as String?),
          organisasiId: $checkedConvert('organisasi_id', (v) => v as String?),
          nama: $checkedConvert('nama', (v) => v as String),
          geom: $checkedConvert(
            'geom',
            (v) => Point.fromJson(v as Map<String, dynamic>),
          ),
          nakes: $checkedConvert('nakes', (v) => (v as num?)?.toInt()),
          ambulans: $checkedConvert('ambulans', (v) => (v as num?)?.toInt()),
          kunjunganHariIni: $checkedConvert(
            'kunjungan_hari_ini',
            (v) => (v as num?)?.toInt(),
          ),
          dirujukHariIni: $checkedConvert(
            'dirujuk_hari_ini',
            (v) => (v as num?)?.toInt(),
          ),
          idTimInduk: $checkedConvert('id_tim_induk', (v) => v as String?),
          aktif: $checkedConvert('aktif', (v) => v as bool?),
        );
        return val;
      },
      fieldKeyMap: const {
        'haulId': 'haul_id',
        'organisasiId': 'organisasi_id',
        'kunjunganHariIni': 'kunjungan_hari_ini',
        'dirujukHariIni': 'dirujuk_hari_ini',
        'idTimInduk': 'id_tim_induk',
      },
    );

Map<String, dynamic> _$PoskoKesehatanToJson(PoskoKesehatan instance) =>
    <String, dynamic>{
      'id': instance.id,
      'haul_id': ?instance.haulId,
      'organisasi_id': ?instance.organisasiId,
      'nama': instance.nama,
      'geom': instance.geom.toJson(),
      'nakes': ?instance.nakes,
      'ambulans': ?instance.ambulans,
      'kunjungan_hari_ini': ?instance.kunjunganHariIni,
      'dirujuk_hari_ini': ?instance.dirujukHariIni,
      'id_tim_induk': ?instance.idTimInduk,
      'aktif': ?instance.aktif,
    };
