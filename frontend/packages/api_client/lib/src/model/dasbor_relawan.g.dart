// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dasbor_relawan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DasborRelawan _$DasborRelawanFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'DasborRelawan',
      json,
      ($checkedConvert) {
        final val = DasborRelawan(
          aktif: $checkedConvert('aktif', (v) => (v as num?)?.toInt()),
          checkinHariIni: $checkedConvert(
            'checkin_hari_ini',
            (v) => (v as num?)?.toInt(),
          ),
          penugasanAktif: $checkedConvert(
            'penugasan_aktif',
            (v) => (v as num?)?.toInt(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'checkinHariIni': 'checkin_hari_ini',
        'penugasanAktif': 'penugasan_aktif',
      },
    );

Map<String, dynamic> _$DasborRelawanToJson(DasborRelawan instance) =>
    <String, dynamic>{
      'aktif': ?instance.aktif,
      'checkin_hari_ini': ?instance.checkinHariIni,
      'penugasan_aktif': ?instance.penugasanAktif,
    };
