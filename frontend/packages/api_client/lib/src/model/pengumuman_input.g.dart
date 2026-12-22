// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pengumuman_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PengumumanInput _$PengumumanInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PengumumanInput', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['judul', 'isi', 'sasaran']);
      final val = PengumumanInput(
        judul: $checkedConvert('judul', (v) => v as String),
        isi: $checkedConvert('isi', (v) => v as String),
        sasaran: $checkedConvert(
          'sasaran',
          (v) => $enumDecode(_$PengumumanInputSasaranEnumEnumMap, v),
        ),
        sasaranId: $checkedConvert('sasaran_id', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'sasaranId': 'sasaran_id'});

Map<String, dynamic> _$PengumumanInputToJson(PengumumanInput instance) =>
    <String, dynamic>{
      'judul': instance.judul,
      'isi': instance.isi,
      'sasaran': _$PengumumanInputSasaranEnumEnumMap[instance.sasaran]!,
      'sasaran_id': ?instance.sasaranId,
    };

const _$PengumumanInputSasaranEnumEnumMap = {
  PengumumanInputSasaranEnum.publik: 'publik',
  PengumumanInputSasaranEnum.semuaPetugas: 'semua_petugas',
  PengumumanInputSasaranEnum.zonaKoordinasi: 'zona_koordinasi',
  PengumumanInputSasaranEnum.organisasi: 'organisasi',
};
