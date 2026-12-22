// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dasbor_jalur.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DasborJalur _$DasborJalurFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DasborJalur', json, ($checkedConvert) {
      final val = DasborJalur(
        macet: $checkedConvert('macet', (v) => (v as num?)?.toInt()),
        ditutup: $checkedConvert('ditutup', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$DasborJalurToJson(DasborJalur instance) =>
    <String, dynamic>{'macet': ?instance.macet, 'ditutup': ?instance.ditutup};
