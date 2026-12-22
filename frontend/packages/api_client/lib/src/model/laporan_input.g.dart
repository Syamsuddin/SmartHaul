// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laporan_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LaporanInput _$LaporanInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'LaporanInput',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['jenis', 'deskripsi', 'client_uuid', 'waktu'],
        );
        final val = LaporanInput(
          haulId: $checkedConvert('haul_id', (v) => v as String?),
          jenis: $checkedConvert(
            'jenis',
            (v) => $enumDecode(_$JenisLaporanEnumMap, v),
          ),
          prioritas: $checkedConvert(
            'prioritas',
            (v) => $enumDecodeNullable(_$PrioritasEnumMap, v),
          ),
          lokasiTeks: $checkedConvert('lokasi_teks', (v) => v as String?),
          geom: $checkedConvert(
            'geom',
            (v) => v == null ? null : Point.fromJson(v as Map<String, dynamic>),
          ),
          poskoId: $checkedConvert('posko_id', (v) => v as String?),
          deskripsi: $checkedConvert('deskripsi', (v) => v as String),
          sumber: $checkedConvert(
            'sumber',
            (v) => $enumDecodeNullable(_$LaporanInputSumberEnumEnumMap, v),
          ),
          pelaporNama: $checkedConvert('pelapor_nama', (v) => v as String?),
          pelaporHp: $checkedConvert('pelapor_hp', (v) => v as String?),
          dataAnak: $checkedConvert(
            'data_anak',
            (v) => v == null
                ? null
                : LaporanInputDataAnak.fromJson(v as Map<String, dynamic>),
          ),
          clientUuid: $checkedConvert('client_uuid', (v) => v as String),
          waktu: $checkedConvert('waktu', (v) => DateTime.parse(v as String)),
        );
        return val;
      },
      fieldKeyMap: const {
        'haulId': 'haul_id',
        'lokasiTeks': 'lokasi_teks',
        'poskoId': 'posko_id',
        'pelaporNama': 'pelapor_nama',
        'pelaporHp': 'pelapor_hp',
        'dataAnak': 'data_anak',
        'clientUuid': 'client_uuid',
      },
    );

Map<String, dynamic> _$LaporanInputToJson(LaporanInput instance) =>
    <String, dynamic>{
      'haul_id': ?instance.haulId,
      'jenis': _$JenisLaporanEnumMap[instance.jenis]!,
      'prioritas': ?_$PrioritasEnumMap[instance.prioritas],
      'lokasi_teks': ?instance.lokasiTeks,
      'geom': ?instance.geom?.toJson(),
      'posko_id': ?instance.poskoId,
      'deskripsi': instance.deskripsi,
      'sumber': ?_$LaporanInputSumberEnumEnumMap[instance.sumber],
      'pelapor_nama': ?instance.pelaporNama,
      'pelapor_hp': ?instance.pelaporHp,
      'data_anak': ?instance.dataAnak?.toJson(),
      'client_uuid': instance.clientUuid,
      'waktu': instance.waktu.toIso8601String(),
    };

const _$JenisLaporanEnumMap = {
  JenisLaporan.anakHilang: 'anak_hilang',
  JenisLaporan.barangHilang: 'barang_hilang',
  JenisLaporan.medis: 'medis',
  JenisLaporan.insiden: 'insiden',
  JenisLaporan.kemacetan: 'kemacetan',
  JenisLaporan.lainnya: 'lainnya',
};

const _$PrioritasEnumMap = {
  Prioritas.darurat: 'darurat',
  Prioritas.tinggi: 'tinggi',
  Prioritas.normal: 'normal',
  Prioritas.rendah: 'rendah',
};

const _$LaporanInputSumberEnumEnumMap = {
  LaporanInputSumberEnum.aplikasi: 'aplikasi',
  LaporanInputSumberEnum.wa: 'wa',
  LaporanInputSumberEnum.telepon: 'telepon',
  LaporanInputSumberEnum.langsung: 'langsung',
};
