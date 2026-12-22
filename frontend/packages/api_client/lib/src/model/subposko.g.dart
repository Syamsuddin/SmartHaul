// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subposko.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Subposko _$SubposkoFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Subposko',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['id', 'posko_id', 'nama', 'aktif']);
    final val = Subposko(
      id: $checkedConvert('id', (v) => v as String),
      poskoId: $checkedConvert('posko_id', (v) => v as String),
      zonaKoordinasiId: $checkedConvert(
        'zona_koordinasi_id',
        (v) => v as String?,
      ),
      nomor: $checkedConvert('nomor', (v) => (v as num?)?.toInt()),
      nama: $checkedConvert('nama', (v) => v as String),
      lokasi: $checkedConvert('lokasi', (v) => v as String?),
      geom: $checkedConvert(
        'geom',
        (v) => v == null ? null : Point.fromJson(v as Map<String, dynamic>),
      ),
      frekuensiRadio: $checkedConvert('frekuensi_radio', (v) => v as String?),
      lingkup: $checkedConvert('lingkup', (v) => v as String?),
      luarDaerah: $checkedConvert('luar_daerah', (v) => v as bool?),
      isPoskoTerluar: $checkedConvert('is_posko_terluar', (v) => v as bool?),
      bolehPerempuan: $checkedConvert('boleh_perempuan', (v) => v as bool?),
      kecamatanId: $checkedConvert('kecamatan_id', (v) => v as String?),
      desaId: $checkedConvert('desa_id', (v) => v as String?),
      keterangan: $checkedConvert('keterangan', (v) => v as String?),
      aktif: $checkedConvert('aktif', (v) => v as bool),
    );
    return val;
  },
  fieldKeyMap: const {
    'poskoId': 'posko_id',
    'zonaKoordinasiId': 'zona_koordinasi_id',
    'frekuensiRadio': 'frekuensi_radio',
    'luarDaerah': 'luar_daerah',
    'isPoskoTerluar': 'is_posko_terluar',
    'bolehPerempuan': 'boleh_perempuan',
    'kecamatanId': 'kecamatan_id',
    'desaId': 'desa_id',
  },
);

Map<String, dynamic> _$SubposkoToJson(Subposko instance) => <String, dynamic>{
  'id': instance.id,
  'posko_id': instance.poskoId,
  'zona_koordinasi_id': ?instance.zonaKoordinasiId,
  'nomor': ?instance.nomor,
  'nama': instance.nama,
  'lokasi': ?instance.lokasi,
  'geom': ?instance.geom?.toJson(),
  'frekuensi_radio': ?instance.frekuensiRadio,
  'lingkup': ?instance.lingkup,
  'luar_daerah': ?instance.luarDaerah,
  'is_posko_terluar': ?instance.isPoskoTerluar,
  'boleh_perempuan': ?instance.bolehPerempuan,
  'kecamatan_id': ?instance.kecamatanId,
  'desa_id': ?instance.desaId,
  'keterangan': ?instance.keterangan,
  'aktif': instance.aktif,
};
