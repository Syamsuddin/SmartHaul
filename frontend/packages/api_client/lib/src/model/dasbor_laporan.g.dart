// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dasbor_laporan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DasborLaporan _$DasborLaporanFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'DasborLaporan',
      json,
      ($checkedConvert) {
        final val = DasborLaporan(
          baru: $checkedConvert('baru', (v) => (v as num?)?.toInt()),
          ditugaskan: $checkedConvert(
            'ditugaskan',
            (v) => (v as num?)?.toInt(),
          ),
          ditangani: $checkedConvert('ditangani', (v) => (v as num?)?.toInt()),
          selesaiHariIni: $checkedConvert(
            'selesai_hari_ini',
            (v) => (v as num?)?.toInt(),
          ),
          medianMenitKeTugas: $checkedConvert(
            'median_menit_ke_tugas',
            (v) => v as num?,
          ),
          daruratTerbuka: $checkedConvert(
            'darurat_terbuka',
            (v) => (v as num?)?.toInt(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'selesaiHariIni': 'selesai_hari_ini',
        'medianMenitKeTugas': 'median_menit_ke_tugas',
        'daruratTerbuka': 'darurat_terbuka',
      },
    );

Map<String, dynamic> _$DasborLaporanToJson(DasborLaporan instance) =>
    <String, dynamic>{
      'baru': ?instance.baru,
      'ditugaskan': ?instance.ditugaskan,
      'ditangani': ?instance.ditangani,
      'selesai_hari_ini': ?instance.selesaiHariIni,
      'median_menit_ke_tugas': ?instance.medianMenitKeTugas,
      'darurat_terbuka': ?instance.daruratTerbuka,
    };
