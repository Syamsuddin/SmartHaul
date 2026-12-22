// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'organisasi.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Organisasi _$OrganisasiFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Organisasi', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'nama', 'jenis', 'aktif']);
      final val = Organisasi(
        id: $checkedConvert('id', (v) => v as String),
        nama: $checkedConvert('nama', (v) => v as String),
        jenis: $checkedConvert(
          'jenis',
          (v) => $enumDecode(_$OrganisasiJenisEnumEnumMap, v),
        ),
        kontakHp: $checkedConvert('kontak_hp', (v) => v as String?),
        aktif: $checkedConvert('aktif', (v) => v as bool),
      );
      return val;
    }, fieldKeyMap: const {'kontakHp': 'kontak_hp'});

Map<String, dynamic> _$OrganisasiToJson(Organisasi instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama': instance.nama,
      'jenis': _$OrganisasiJenisEnumEnumMap[instance.jenis]!,
      'kontak_hp': ?instance.kontakHp,
      'aktif': instance.aktif,
    };

const _$OrganisasiJenisEnumEnumMap = {
  OrganisasiJenisEnum.mitra: 'mitra',
  OrganisasiJenisEnum.kontingen: 'kontingen',
};
