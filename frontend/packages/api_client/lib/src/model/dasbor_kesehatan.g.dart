// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dasbor_kesehatan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DasborKesehatan _$DasborKesehatanFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'DasborKesehatan',
      json,
      ($checkedConvert) {
        final val = DasborKesehatan(
          kunjunganHariIni: $checkedConvert(
            'kunjungan_hari_ini',
            (v) => (v as num?)?.toInt(),
          ),
          dirujukHariIni: $checkedConvert(
            'dirujuk_hari_ini',
            (v) => (v as num?)?.toInt(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'kunjunganHariIni': 'kunjungan_hari_ini',
        'dirujukHariIni': 'dirujuk_hari_ini',
      },
    );

Map<String, dynamic> _$DasborKesehatanToJson(DasborKesehatan instance) =>
    <String, dynamic>{
      'kunjungan_hari_ini': ?instance.kunjunganHariIni,
      'dirujuk_hari_ini': ?instance.dirujukHariIni,
    };
