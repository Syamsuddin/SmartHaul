// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kantong_parkir.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KantongParkir _$KantongParkirFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'KantongParkir',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'id',
            'haul_id',
            'kode',
            'nama',
            'zona_stiker_id',
            'kapasitas',
            'terisi',
          ],
        );
        final val = KantongParkir(
          id: $checkedConvert('id', (v) => v as String),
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
            (v) => v == null ? null : Point.fromJson(v as Map<String, dynamic>),
          ),
          jarakKm: $checkedConvert('jarak_km', (v) => v as num?),
          shuttle: $checkedConvert('shuttle', (v) => v as bool?),
          idTimInduk: $checkedConvert('id_tim_induk', (v) => v as String?),
          kapasitas: $checkedConvert(
            'kapasitas',
            (v) => KantongParkirKapasitas.fromJson(v as Map<String, dynamic>),
          ),
          terisi: $checkedConvert(
            'terisi',
            (v) => KantongParkirKapasitas.fromJson(v as Map<String, dynamic>),
          ),
          persenTerisi: $checkedConvert(
            'persen_terisi',
            (v) => (v as num?)?.toInt(),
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
        'persenTerisi': 'persen_terisi',
      },
    );

Map<String, dynamic> _$KantongParkirToJson(KantongParkir instance) =>
    <String, dynamic>{
      'id': instance.id,
      'haul_id': instance.haulId,
      'kode': instance.kode,
      'nama': instance.nama,
      'zona_stiker_id': instance.zonaStikerId,
      'persimpangan_akses_id': ?instance.persimpanganAksesId,
      'geom': ?instance.geom?.toJson(),
      'titik': ?instance.titik?.toJson(),
      'jarak_km': ?instance.jarakKm,
      'shuttle': ?instance.shuttle,
      'id_tim_induk': ?instance.idTimInduk,
      'kapasitas': instance.kapasitas.toJson(),
      'terisi': instance.terisi.toJson(),
      'persen_terisi': ?instance.persenTerisi,
      'aktif': ?instance.aktif,
    };
