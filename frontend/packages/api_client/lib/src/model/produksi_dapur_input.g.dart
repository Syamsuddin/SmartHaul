// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'produksi_dapur_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProduksiDapurInput _$ProduksiDapurInputFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ProduksiDapurInput',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['client_uuid', 'waktu']);
    final val = ProduksiDapurInput(
      porsiMasak: $checkedConvert('porsi_masak', (v) => (v as num?)?.toInt()),
      porsiSalur: $checkedConvert('porsi_salur', (v) => (v as num?)?.toInt()),
      clientUuid: $checkedConvert('client_uuid', (v) => v as String),
      waktu: $checkedConvert('waktu', (v) => DateTime.parse(v as String)),
    );
    return val;
  },
  fieldKeyMap: const {
    'porsiMasak': 'porsi_masak',
    'porsiSalur': 'porsi_salur',
    'clientUuid': 'client_uuid',
  },
);

Map<String, dynamic> _$ProduksiDapurInputToJson(ProduksiDapurInput instance) =>
    <String, dynamic>{
      'porsi_masak': ?instance.porsiMasak,
      'porsi_salur': ?instance.porsiSalur,
      'client_uuid': instance.clientUuid,
      'waktu': instance.waktu.toIso8601String(),
    };
