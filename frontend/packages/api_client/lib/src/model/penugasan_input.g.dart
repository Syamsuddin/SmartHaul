// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'penugasan_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PenugasanInput _$PenugasanInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PenugasanInput',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['relawan_id']);
        final val = PenugasanInput(
          relawanId: $checkedConvert('relawan_id', (v) => v as String),
          haulId: $checkedConvert('haul_id', (v) => v as String?),
          poskoId: $checkedConvert('posko_id', (v) => v as String?),
          subposkoId: $checkedConvert('subposko_id', (v) => v as String?),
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
            (v) => $enumDecodeNullable(_$PenugasanInputStatusEnumEnumMap, v),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'relawanId': 'relawan_id',
        'haulId': 'haul_id',
        'poskoId': 'posko_id',
        'subposkoId': 'subposko_id',
        'peranLapangan': 'peran_lapangan',
        'shiftMulai': 'shift_mulai',
        'shiftSelesai': 'shift_selesai',
        'tanggalMulai': 'tanggal_mulai',
        'tanggalSelesai': 'tanggal_selesai',
      },
    );

Map<String, dynamic> _$PenugasanInputToJson(PenugasanInput instance) =>
    <String, dynamic>{
      'relawan_id': instance.relawanId,
      'haul_id': ?instance.haulId,
      'posko_id': ?instance.poskoId,
      'subposko_id': ?instance.subposkoId,
      'peran_lapangan': ?instance.peranLapangan,
      'tugas': ?instance.tugas,
      'shift_mulai': ?instance.shiftMulai?.toIso8601String(),
      'shift_selesai': ?instance.shiftSelesai?.toIso8601String(),
      'tanggal_mulai': ?instance.tanggalMulai?.toIso8601String(),
      'tanggal_selesai': ?instance.tanggalSelesai?.toIso8601String(),
      'status': ?_$PenugasanInputStatusEnumEnumMap[instance.status],
    };

const _$PenugasanInputStatusEnumEnumMap = {
  PenugasanInputStatusEnum.aktif: 'aktif',
  PenugasanInputStatusEnum.selesai: 'selesai',
  PenugasanInputStatusEnum.dibatalkan: 'dibatalkan',
};
