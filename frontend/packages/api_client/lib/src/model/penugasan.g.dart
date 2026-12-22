// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'penugasan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Penugasan _$PenugasanFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Penugasan',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['id', 'relawan_id', 'haul_id', 'status'],
    );
    final val = Penugasan(
      id: $checkedConvert('id', (v) => v as String),
      relawanId: $checkedConvert('relawan_id', (v) => v as String),
      relawanNama: $checkedConvert('relawan_nama', (v) => v as String?),
      haulId: $checkedConvert('haul_id', (v) => v as String),
      poskoId: $checkedConvert('posko_id', (v) => v as String?),
      subposkoId: $checkedConvert('subposko_id', (v) => v as String?),
      lokasiNama: $checkedConvert('lokasi_nama', (v) => v as String?),
      peranLapangan: $checkedConvert('peran_lapangan', (v) => v as String?),
      tugas: $checkedConvert('tugas', (v) => v as String?),
      shiftMulai: $checkedConvert(
        'shift_mulai',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      shiftSelesai: $checkedConvert(
        'shift_selesai',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      tanggalMulai: $checkedConvert(
        'tanggal_mulai',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      tanggalSelesai: $checkedConvert(
        'tanggal_selesai',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(_$PenugasanStatusEnumEnumMap, v),
      ),
      checkinAt: $checkedConvert(
        'checkin_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      laporanId: $checkedConvert('laporan_id', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'relawanId': 'relawan_id',
    'relawanNama': 'relawan_nama',
    'haulId': 'haul_id',
    'poskoId': 'posko_id',
    'subposkoId': 'subposko_id',
    'lokasiNama': 'lokasi_nama',
    'peranLapangan': 'peran_lapangan',
    'shiftMulai': 'shift_mulai',
    'shiftSelesai': 'shift_selesai',
    'tanggalMulai': 'tanggal_mulai',
    'tanggalSelesai': 'tanggal_selesai',
    'checkinAt': 'checkin_at',
    'laporanId': 'laporan_id',
  },
);

Map<String, dynamic> _$PenugasanToJson(Penugasan instance) => <String, dynamic>{
  'id': instance.id,
  'relawan_id': instance.relawanId,
  'relawan_nama': ?instance.relawanNama,
  'haul_id': instance.haulId,
  'posko_id': ?instance.poskoId,
  'subposko_id': ?instance.subposkoId,
  'lokasi_nama': ?instance.lokasiNama,
  'peran_lapangan': ?instance.peranLapangan,
  'tugas': ?instance.tugas,
  'shift_mulai': ?instance.shiftMulai?.toIso8601String(),
  'shift_selesai': ?instance.shiftSelesai?.toIso8601String(),
  'tanggal_mulai': ?instance.tanggalMulai?.toIso8601String(),
  'tanggal_selesai': ?instance.tanggalSelesai?.toIso8601String(),
  'status': _$PenugasanStatusEnumEnumMap[instance.status]!,
  'checkin_at': ?instance.checkinAt?.toIso8601String(),
  'laporan_id': ?instance.laporanId,
};

const _$PenugasanStatusEnumEnumMap = {
  PenugasanStatusEnum.aktif: 'aktif',
  PenugasanStatusEnum.selesai: 'selesai',
  PenugasanStatusEnum.dibatalkan: 'dibatalkan',
};
