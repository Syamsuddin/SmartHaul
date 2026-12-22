// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pengguna_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PenggunaInput _$PenggunaInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PenggunaInput',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['nama', 'username', 'peran']);
        final val = PenggunaInput(
          nama: $checkedConvert('nama', (v) => v as String),
          username: $checkedConvert('username', (v) => v as String),
          hp: $checkedConvert('hp', (v) => v as String?),
          password: $checkedConvert('password', (v) => v as String?),
          peran: $checkedConvert(
            'peran',
            (v) => $enumDecode(_$PeranEnumMap, v),
          ),
          modul: $checkedConvert(
            'modul',
            (v) => (v as List<dynamic>?)
                ?.map((e) => $enumDecode(_$ModulEnumMap, e))
                .toList(),
          ),
          organisasiId: $checkedConvert('organisasi_id', (v) => v as String?),
          zonaKoordinasiId: $checkedConvert(
            'zona_koordinasi_id',
            (v) => v as String?,
          ),
          relawanId: $checkedConvert('relawan_id', (v) => v as String?),
          aktif: $checkedConvert('aktif', (v) => v as bool?),
        );
        return val;
      },
      fieldKeyMap: const {
        'organisasiId': 'organisasi_id',
        'zonaKoordinasiId': 'zona_koordinasi_id',
        'relawanId': 'relawan_id',
      },
    );

Map<String, dynamic> _$PenggunaInputToJson(PenggunaInput instance) =>
    <String, dynamic>{
      'nama': instance.nama,
      'username': instance.username,
      'hp': ?instance.hp,
      'password': ?instance.password,
      'peran': _$PeranEnumMap[instance.peran]!,
      'modul': ?instance.modul?.map((e) => _$ModulEnumMap[e]!).toList(),
      'organisasi_id': ?instance.organisasiId,
      'zona_koordinasi_id': ?instance.zonaKoordinasiId,
      'relawan_id': ?instance.relawanId,
      'aktif': ?instance.aktif,
    };

const _$PeranEnumMap = {
  Peran.admin: 'admin',
  Peran.koordinator: 'koordinator',
  Peran.petugas: 'petugas',
  Peran.relawan: 'relawan',
};

const _$ModulEnumMap = {
  Modul.parkir: 'parkir',
  Modul.dapur: 'dapur',
  Modul.kesehatan: 'kesehatan',
  Modul.logistik: 'logistik',
  Modul.persimpangan: 'persimpangan',
};
