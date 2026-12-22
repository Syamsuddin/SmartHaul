// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dasbor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Dasbor _$DasborFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('Dasbor', json, ($checkedConvert) {
  final val = Dasbor(
    haul: $checkedConvert(
      'haul',
      (v) => v == null ? null : Haul.fromJson(v as Map<String, dynamic>),
    ),
    laporan: $checkedConvert(
      'laporan',
      (v) =>
          v == null ? null : DasborLaporan.fromJson(v as Map<String, dynamic>),
    ),
    parkir: $checkedConvert(
      'parkir',
      (v) =>
          v == null ? null : DasborParkir.fromJson(v as Map<String, dynamic>),
    ),
    relawan: $checkedConvert(
      'relawan',
      (v) =>
          v == null ? null : DasborRelawan.fromJson(v as Map<String, dynamic>),
    ),
    logistik: $checkedConvert(
      'logistik',
      (v) =>
          v == null ? null : DasborLogistik.fromJson(v as Map<String, dynamic>),
    ),
    dapur: $checkedConvert(
      'dapur',
      (v) => v == null ? null : DasborDapur.fromJson(v as Map<String, dynamic>),
    ),
    kesehatan: $checkedConvert(
      'kesehatan',
      (v) => v == null
          ? null
          : DasborKesehatan.fromJson(v as Map<String, dynamic>),
    ),
    jalur: $checkedConvert(
      'jalur',
      (v) => v == null ? null : DasborJalur.fromJson(v as Map<String, dynamic>),
    ),
    sinkron: $checkedConvert(
      'sinkron',
      (v) =>
          v == null ? null : DasborSinkron.fromJson(v as Map<String, dynamic>),
    ),
    diperbaruiAt: $checkedConvert(
      'diperbarui_at',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
}, fieldKeyMap: const {'diperbaruiAt': 'diperbarui_at'});

Map<String, dynamic> _$DasborToJson(Dasbor instance) => <String, dynamic>{
  'haul': ?instance.haul?.toJson(),
  'laporan': ?instance.laporan?.toJson(),
  'parkir': ?instance.parkir?.toJson(),
  'relawan': ?instance.relawan?.toJson(),
  'logistik': ?instance.logistik?.toJson(),
  'dapur': ?instance.dapur?.toJson(),
  'kesehatan': ?instance.kesehatan?.toJson(),
  'jalur': ?instance.jalur?.toJson(),
  'sinkron': ?instance.sinkron?.toJson(),
  'diperbarui_at': ?instance.diperbaruiAt?.toIso8601String(),
};
