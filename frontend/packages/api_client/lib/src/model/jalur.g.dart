// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jalur.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Jalur _$JalurFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Jalur',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'id',
        'kode',
        'nama',
        'p_awal_id',
        'p_akhir_id',
        'geom',
      ],
    );
    final val = Jalur(
      id: $checkedConvert('id', (v) => v as String),
      kode: $checkedConvert('kode', (v) => v as String),
      nama: $checkedConvert('nama', (v) => v as String),
      pAwalId: $checkedConvert('p_awal_id', (v) => v as String),
      pAkhirId: $checkedConvert('p_akhir_id', (v) => v as String),
      geom: $checkedConvert(
        'geom',
        (v) => LineString.fromJson(v as Map<String, dynamic>),
      ),
      panjangM: $checkedConvert('panjang_m', (v) => (v as num?)?.toInt()),
      lajur: $checkedConvert('lajur', (v) => (v as num?)?.toInt()),
      kondisiTerakhir: $checkedConvert(
        'kondisi_terakhir',
        (v) =>
            v == null ? null : KondisiJalur.fromJson(v as Map<String, dynamic>),
      ),
      aktif: $checkedConvert('aktif', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'pAwalId': 'p_awal_id',
    'pAkhirId': 'p_akhir_id',
    'panjangM': 'panjang_m',
    'kondisiTerakhir': 'kondisi_terakhir',
  },
);

Map<String, dynamic> _$JalurToJson(Jalur instance) => <String, dynamic>{
  'id': instance.id,
  'kode': instance.kode,
  'nama': instance.nama,
  'p_awal_id': instance.pAwalId,
  'p_akhir_id': instance.pAkhirId,
  'geom': instance.geom.toJson(),
  'panjang_m': ?instance.panjangM,
  'lajur': ?instance.lajur,
  'kondisi_terakhir': ?instance.kondisiTerakhir?.toJson(),
  'aktif': ?instance.aktif,
};
