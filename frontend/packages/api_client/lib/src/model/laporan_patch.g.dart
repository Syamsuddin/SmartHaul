// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laporan_patch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LaporanPatch _$LaporanPatchFromJson(Map<String, dynamic> json) =>
    $checkedCreate('LaporanPatch', json, ($checkedConvert) {
      final val = LaporanPatch(
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(_$StatusLaporanEnumMap, v),
        ),
        prioritas: $checkedConvert(
          'prioritas',
          (v) => $enumDecodeNullable(_$PrioritasEnumMap, v),
        ),
        catatan: $checkedConvert('catatan', (v) => v as String?),
        lokasiTeks: $checkedConvert('lokasi_teks', (v) => v as String?),
        geom: $checkedConvert(
          'geom',
          (v) => v == null ? null : Point.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'lokasiTeks': 'lokasi_teks'});

Map<String, dynamic> _$LaporanPatchToJson(LaporanPatch instance) =>
    <String, dynamic>{
      'status': ?_$StatusLaporanEnumMap[instance.status],
      'prioritas': ?_$PrioritasEnumMap[instance.prioritas],
      'catatan': ?instance.catatan,
      'lokasi_teks': ?instance.lokasiTeks,
      'geom': ?instance.geom?.toJson(),
    };

const _$StatusLaporanEnumMap = {
  StatusLaporan.baru: 'baru',
  StatusLaporan.ditugaskan: 'ditugaskan',
  StatusLaporan.ditangani: 'ditangani',
  StatusLaporan.selesai: 'selesai',
  StatusLaporan.diarsipkan: 'diarsipkan',
};

const _$PrioritasEnumMap = {
  Prioritas.darurat: 'darurat',
  Prioritas.tinggi: 'tinggi',
  Prioritas.normal: 'normal',
  Prioritas.rendah: 'rendah',
};
