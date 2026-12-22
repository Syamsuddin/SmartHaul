// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'laporan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Laporan _$LaporanFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Laporan',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['id', 'jenis', 'prioritas', 'status', 'dibuat_at'],
    );
    final val = Laporan(
      id: $checkedConvert('id', (v) => v as String),
      haulId: $checkedConvert('haul_id', (v) => v as String?),
      jenis: $checkedConvert(
        'jenis',
        (v) => $enumDecode(_$JenisLaporanEnumMap, v),
      ),
      prioritas: $checkedConvert(
        'prioritas',
        (v) => $enumDecode(_$PrioritasEnumMap, v),
      ),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(_$StatusLaporanEnumMap, v),
      ),
      lokasiTeks: $checkedConvert('lokasi_teks', (v) => v as String?),
      geom: $checkedConvert(
        'geom',
        (v) => v == null ? null : Point.fromJson(v as Map<String, dynamic>),
      ),
      poskoId: $checkedConvert('posko_id', (v) => v as String?),
      deskripsi: $checkedConvert('deskripsi', (v) => v as String?),
      sumber: $checkedConvert(
        'sumber',
        (v) => $enumDecodeNullable(_$LaporanSumberEnumEnumMap, v),
      ),
      pelaporNama: $checkedConvert('pelapor_nama', (v) => v as String?),
      pelaporHp: $checkedConvert('pelapor_hp', (v) => v as String?),
      dataAnak: $checkedConvert(
        'data_anak',
        (v) => v == null
            ? null
            : LaporanDataAnak.fromJson(v as Map<String, dynamic>),
      ),
      relawanId: $checkedConvert('relawan_id', (v) => v as String?),
      pesanWaId: $checkedConvert('pesan_wa_id', (v) => v as String?),
      dibuatAt: $checkedConvert(
        'dibuat_at',
        (v) => DateTime.parse(v as String),
      ),
      ditugaskanAt: $checkedConvert(
        'ditugaskan_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      selesaiAt: $checkedConvert(
        'selesai_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      catatan: $checkedConvert('catatan', (v) => v as String?),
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
    'relawanId': 'relawan_id',
    'pesanWaId': 'pesan_wa_id',
    'dibuatAt': 'dibuat_at',
    'ditugaskanAt': 'ditugaskan_at',
    'selesaiAt': 'selesai_at',
  },
);

Map<String, dynamic> _$LaporanToJson(Laporan instance) => <String, dynamic>{
  'id': instance.id,
  'haul_id': ?instance.haulId,
  'jenis': _$JenisLaporanEnumMap[instance.jenis]!,
  'prioritas': _$PrioritasEnumMap[instance.prioritas]!,
  'status': _$StatusLaporanEnumMap[instance.status]!,
  'lokasi_teks': ?instance.lokasiTeks,
  'geom': ?instance.geom?.toJson(),
  'posko_id': ?instance.poskoId,
  'deskripsi': ?instance.deskripsi,
  'sumber': ?_$LaporanSumberEnumEnumMap[instance.sumber],
  'pelapor_nama': ?instance.pelaporNama,
  'pelapor_hp': ?instance.pelaporHp,
  'data_anak': ?instance.dataAnak?.toJson(),
  'relawan_id': ?instance.relawanId,
  'pesan_wa_id': ?instance.pesanWaId,
  'dibuat_at': instance.dibuatAt.toIso8601String(),
  'ditugaskan_at': ?instance.ditugaskanAt?.toIso8601String(),
  'selesai_at': ?instance.selesaiAt?.toIso8601String(),
  'catatan': ?instance.catatan,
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

const _$StatusLaporanEnumMap = {
  StatusLaporan.baru: 'baru',
  StatusLaporan.ditugaskan: 'ditugaskan',
  StatusLaporan.ditangani: 'ditangani',
  StatusLaporan.selesai: 'selesai',
  StatusLaporan.diarsipkan: 'diarsipkan',
};

const _$LaporanSumberEnumEnumMap = {
  LaporanSumberEnum.aplikasi: 'aplikasi',
  LaporanSumberEnum.wa: 'wa',
  LaporanSumberEnum.telepon: 'telepon',
  LaporanSumberEnum.langsung: 'langsung',
};
