// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'organisasi_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrganisasiInput _$OrganisasiInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('OrganisasiInput', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['nama', 'jenis']);
      final val = OrganisasiInput(
        nama: $checkedConvert('nama', (v) => v as String),
        jenis: $checkedConvert(
          'jenis',
          (v) => $enumDecode(_$OrganisasiInputJenisEnumEnumMap, v),
        ),
        kontakHp: $checkedConvert('kontak_hp', (v) => v as String?),
        aktif: $checkedConvert('aktif', (v) => v as bool?),
      );
      return val;
    }, fieldKeyMap: const {'kontakHp': 'kontak_hp'});

Map<String, dynamic> _$OrganisasiInputToJson(OrganisasiInput instance) =>
    <String, dynamic>{
      'nama': instance.nama,
      'jenis': _$OrganisasiInputJenisEnumEnumMap[instance.jenis]!,
      'kontak_hp': ?instance.kontakHp,
      'aktif': ?instance.aktif,
    };

const _$OrganisasiInputJenisEnumEnumMap = {
  OrganisasiInputJenisEnum.mitra: 'mitra',
  OrganisasiInputJenisEnum.kontingen: 'kontingen',
};
