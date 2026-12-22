// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pengguna.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pengguna _$PenggunaFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Pengguna',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['id', 'nama', 'username', 'peran', 'aktif'],
    );
    final val = Pengguna(
      id: $checkedConvert('id', (v) => v as String),
      nama: $checkedConvert('nama', (v) => v as String),
      username: $checkedConvert('username', (v) => v as String),
      hp: $checkedConvert('hp', (v) => v as String?),
      peran: $checkedConvert('peran', (v) => $enumDecode(_$PeranEnumMap, v)),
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
      aktif: $checkedConvert('aktif', (v) => v as bool),
      lastLoginAt: $checkedConvert(
        'last_login_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'organisasiId': 'organisasi_id',
    'zonaKoordinasiId': 'zona_koordinasi_id',
    'relawanId': 'relawan_id',
    'lastLoginAt': 'last_login_at',
  },
);

Map<String, dynamic> _$PenggunaToJson(Pengguna instance) => <String, dynamic>{
  'id': instance.id,
  'nama': instance.nama,
  'username': instance.username,
  'hp': ?instance.hp,
  'peran': _$PeranEnumMap[instance.peran]!,
  'modul': ?instance.modul?.map((e) => _$ModulEnumMap[e]!).toList(),
  'organisasi_id': ?instance.organisasiId,
  'zona_koordinasi_id': ?instance.zonaKoordinasiId,
  'relawan_id': ?instance.relawanId,
  'aktif': instance.aktif,
  'last_login_at': ?instance.lastLoginAt?.toIso8601String(),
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
