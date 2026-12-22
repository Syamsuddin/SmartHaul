// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dasbor_dapur.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DasborDapur _$DasborDapurFromJson(Map<String, dynamic> json) => $checkedCreate(
  'DasborDapur',
  json,
  ($checkedConvert) {
    final val = DasborDapur(
      porsiMasak: $checkedConvert('porsi_masak', (v) => (v as num?)?.toInt()),
      porsiSalur: $checkedConvert('porsi_salur', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {'porsiMasak': 'porsi_masak', 'porsiSalur': 'porsi_salur'},
);

Map<String, dynamic> _$DasborDapurToJson(DasborDapur instance) =>
    <String, dynamic>{
      'porsi_masak': ?instance.porsiMasak,
      'porsi_salur': ?instance.porsiSalur,
    };
