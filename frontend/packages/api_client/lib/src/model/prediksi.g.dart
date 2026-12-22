// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prediksi.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Prediksi _$PrediksiFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Prediksi',
  json,
  ($checkedConvert) {
    final val = Prediksi(
      id: $checkedConvert('id', (v) => v as String?),
      haulId: $checkedConvert('haul_id', (v) => v as String?),
      objek: $checkedConvert('objek', (v) => v as String?),
      nilai: $checkedConvert('nilai', (v) => v as num?),
      rentangBawah: $checkedConvert('rentang_bawah', (v) => v as num?),
      rentangAtas: $checkedConvert('rentang_atas', (v) => v as num?),
      metode: $checkedConvert('metode', (v) => v as String?),
      penjelasanAi: $checkedConvert('penjelasan_ai', (v) => v as String?),
      dihitungAt: $checkedConvert(
        'dihitung_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'haulId': 'haul_id',
    'rentangBawah': 'rentang_bawah',
    'rentangAtas': 'rentang_atas',
    'penjelasanAi': 'penjelasan_ai',
    'dihitungAt': 'dihitung_at',
  },
);

Map<String, dynamic> _$PrediksiToJson(Prediksi instance) => <String, dynamic>{
  'id': ?instance.id,
  'haul_id': ?instance.haulId,
  'objek': ?instance.objek,
  'nilai': ?instance.nilai,
  'rentang_bawah': ?instance.rentangBawah,
  'rentang_atas': ?instance.rentangAtas,
  'metode': ?instance.metode,
  'penjelasan_ai': ?instance.penjelasanAi,
  'dihitung_at': ?instance.dihitungAt?.toIso8601String(),
};
