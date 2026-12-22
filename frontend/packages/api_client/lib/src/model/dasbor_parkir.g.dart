// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dasbor_parkir.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DasborParkir _$DasborParkirFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'DasborParkir',
      json,
      ($checkedConvert) {
        final val = DasborParkir(
          kpTotal: $checkedConvert('kp_total', (v) => (v as num?)?.toInt()),
          kpPenuh: $checkedConvert('kp_penuh', (v) => (v as num?)?.toInt()),
          kpDiAtas90: $checkedConvert(
            'kp_di_atas_90',
            (v) => (v as num?)?.toInt(),
          ),
          terisi: $checkedConvert(
            'terisi',
            (v) => v == null
                ? null
                : KantongParkirKapasitas.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'kpTotal': 'kp_total',
        'kpPenuh': 'kp_penuh',
        'kpDiAtas90': 'kp_di_atas_90',
      },
    );

Map<String, dynamic> _$DasborParkirToJson(DasborParkir instance) =>
    <String, dynamic>{
      'kp_total': ?instance.kpTotal,
      'kp_penuh': ?instance.kpPenuh,
      'kp_di_atas_90': ?instance.kpDiAtas90,
      'terisi': ?instance.terisi?.toJson(),
    };
