// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posko.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Posko _$PoskoFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Posko',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['id', 'zona_koordinasi_id', 'nama', 'geom', 'aktif'],
    );
    final val = Posko(
      id: $checkedConvert('id', (v) => v as String),
      zonaKoordinasiId: $checkedConvert(
        'zona_koordinasi_id',
        (v) => v as String,
      ),
      nomor: $checkedConvert('nomor', (v) => (v as num?)?.toInt()),
      nama: $checkedConvert('nama', (v) => v as String),
      geom: $checkedConvert(
        'geom',
        (v) => Point.fromJson(v as Map<String, dynamic>),
      ),
      frekuensiRadio: $checkedConvert('frekuensi_radio', (v) => v as String?),
      aktif: $checkedConvert('aktif', (v) => v as bool),
      jumlahSubposko: $checkedConvert(
        'jumlah_subposko',
        (v) => (v as num?)?.toInt(),
      ),
      jumlahRelawanAktif: $checkedConvert(
        'jumlah_relawan_aktif',
        (v) => (v as num?)?.toInt(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'zonaKoordinasiId': 'zona_koordinasi_id',
    'frekuensiRadio': 'frekuensi_radio',
    'jumlahSubposko': 'jumlah_subposko',
    'jumlahRelawanAktif': 'jumlah_relawan_aktif',
  },
);

Map<String, dynamic> _$PoskoToJson(Posko instance) => <String, dynamic>{
  'id': instance.id,
  'zona_koordinasi_id': instance.zonaKoordinasiId,
  'nomor': ?instance.nomor,
  'nama': instance.nama,
  'geom': instance.geom.toJson(),
  'frekuensi_radio': ?instance.frekuensiRadio,
  'aktif': instance.aktif,
  'jumlah_subposko': ?instance.jumlahSubposko,
  'jumlah_relawan_aktif': ?instance.jumlahRelawanAktif,
};
