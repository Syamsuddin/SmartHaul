// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pengumuman.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pengumuman _$PengumumanFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Pengumuman',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['id', 'judul', 'isi', 'sasaran', 'status'],
    );
    final val = Pengumuman(
      id: $checkedConvert('id', (v) => v as String),
      judul: $checkedConvert('judul', (v) => v as String),
      isi: $checkedConvert('isi', (v) => v as String),
      sasaran: $checkedConvert(
        'sasaran',
        (v) => $enumDecode(_$PengumumanSasaranEnumEnumMap, v),
      ),
      sasaranId: $checkedConvert('sasaran_id', (v) => v as String?),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(_$PengumumanStatusEnumEnumMap, v),
      ),
      terbitAt: $checkedConvert(
        'terbit_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      penggunaId: $checkedConvert('pengguna_id', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'sasaranId': 'sasaran_id',
    'terbitAt': 'terbit_at',
    'penggunaId': 'pengguna_id',
  },
);

Map<String, dynamic> _$PengumumanToJson(Pengumuman instance) =>
    <String, dynamic>{
      'id': instance.id,
      'judul': instance.judul,
      'isi': instance.isi,
      'sasaran': _$PengumumanSasaranEnumEnumMap[instance.sasaran]!,
      'sasaran_id': ?instance.sasaranId,
      'status': _$PengumumanStatusEnumEnumMap[instance.status]!,
      'terbit_at': ?instance.terbitAt?.toIso8601String(),
      'pengguna_id': ?instance.penggunaId,
    };

const _$PengumumanSasaranEnumEnumMap = {
  PengumumanSasaranEnum.publik: 'publik',
  PengumumanSasaranEnum.semuaPetugas: 'semua_petugas',
  PengumumanSasaranEnum.zonaKoordinasi: 'zona_koordinasi',
  PengumumanSasaranEnum.organisasi: 'organisasi',
};

const _$PengumumanStatusEnumEnumMap = {
  PengumumanStatusEnum.draf: 'draf',
  PengumumanStatusEnum.terbit: 'terbit',
  PengumumanStatusEnum.dicabut: 'dicabut',
};
