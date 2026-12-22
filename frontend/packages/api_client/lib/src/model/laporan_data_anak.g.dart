// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laporan_data_anak.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LaporanDataAnak _$LaporanDataAnakFromJson(Map<String, dynamic> json) =>
    $checkedCreate('LaporanDataAnak', json, ($checkedConvert) {
      final val = LaporanDataAnak(
        nama: $checkedConvert('nama', (v) => v as String?),
        usia: $checkedConvert('usia', (v) => (v as num?)?.toInt()),
        ciri: $checkedConvert('ciri', (v) => v as String?),
        fotoUrl: $checkedConvert('foto_url', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'fotoUrl': 'foto_url'});

Map<String, dynamic> _$LaporanDataAnakToJson(LaporanDataAnak instance) =>
    <String, dynamic>{
      'nama': ?instance.nama,
      'usia': ?instance.usia,
      'ciri': ?instance.ciri,
      'foto_url': ?instance.fotoUrl,
    };
