// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kantong_parkir_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KantongParkirInput _$KantongParkirInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'KantongParkirInput',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'haul_id',
            'kode',
            'nama',
            'zona_stiker_id',
            'titik',
            'kapasitas',
          ],
        );
        final val = KantongParkirInput(
          haulId: $checkedConvert('haul_id', (v) => v as String),
          kode: $checkedConvert('kode', (v) => v as String),
          nama: $checkedConvert('nama', (v) => v as String),
          zonaStikerId: $checkedConvert('zona_stiker_id', (v) => v as String),
          persimpanganAksesId: $checkedConvert(
            'persimpangan_akses_id',
            (v) => v as String?,
          ),
          geom: $checkedConvert(
            'geom',
            (v) =>
                v == null ? null : Polygon.fromJson(v as Map<String, dynamic>),
          ),
          titik: $checkedConvert(
            'titik',
            (v) => Point.fromJson(v as Map<String, dynamic>),
          ),
          jarakKm: $checkedConvert('jarak_km', (v) => v as num?),
          shuttle: $checkedConvert('shuttle', (v) => v as bool?),
          idTimInduk: $checkedConvert('id_tim_induk', (v) => v as String?),
          kapasitas: $checkedConvert(
            'kapasitas',
            (v) => KantongParkirKapasitas.fromJson(v as Map<String, dynamic>),
          ),
          aktif: $checkedConvert('aktif', (v) => v as bool?),
        );
        return val;
      },
      fieldKeyMap: const {
        'haulId': 'haul_id',
        'zonaStikerId': 'zona_stiker_id',
        'persimpanganAksesId': 'persimpangan_akses_id',
        'jarakKm': 'jarak_km',
        'idTimInduk': 'id_tim_induk',
      },
    );

Map<String, dynamic> _$KantongParkirInputToJson(KantongParkirInput instance) =>
    <String, dynamic>{
      'haul_id': instance.haulId,
      'kode': instance.kode,
      'nama': instance.nama,
      'zona_stiker_id': instance.zonaStikerId,
      'persimpangan_akses_id': ?instance.persimpanganAksesId,
      'geom': ?instance.geom?.toJson(),
      'titik': instance.titik.toJson(),
      'jarak_km': ?instance.jarakKm,
      'shuttle': ?instance.shuttle,
      'id_tim_induk': ?instance.idTimInduk,
      'kapasitas': instance.kapasitas.toJson(),
      'aktif': ?instance.aktif,
    };
