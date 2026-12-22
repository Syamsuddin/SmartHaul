// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laporan_input_data_anak.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LaporanInputDataAnak _$LaporanInputDataAnakFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('LaporanInputDataAnak', json, ($checkedConvert) {
  final val = LaporanInputDataAnak(
    nama: $checkedConvert('nama', (v) => v as String?),
    usia: $checkedConvert('usia', (v) => (v as num?)?.toInt()),
    ciri: $checkedConvert('ciri', (v) => v as String?),
    fotoBase64: $checkedConvert('foto_base64', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'fotoBase64': 'foto_base64'});

Map<String, dynamic> _$LaporanInputDataAnakToJson(
  LaporanInputDataAnak instance,
) => <String, dynamic>{
  'nama': ?instance.nama,
  'usia': ?instance.usia,
  'ciri': ?instance.ciri,
  'foto_base64': ?instance.fotoBase64,
};
