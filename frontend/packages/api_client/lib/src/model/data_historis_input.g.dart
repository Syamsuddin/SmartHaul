// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_historis_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DataHistorisInput _$DataHistorisInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DataHistorisInput', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['haul_id', 'metrik', 'nilai']);
      final val = DataHistorisInput(
        haulId: $checkedConvert('haul_id', (v) => v as String),
        metrik: $checkedConvert('metrik', (v) => v as String),
        objekId: $checkedConvert('objek_id', (v) => v as String?),
        nilai: $checkedConvert('nilai', (v) => v as num),
        sumber: $checkedConvert('sumber', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'haulId': 'haul_id', 'objekId': 'objek_id'});

Map<String, dynamic> _$DataHistorisInputToJson(DataHistorisInput instance) =>
    <String, dynamic>{
      'haul_id': instance.haulId,
      'metrik': instance.metrik,
      'objek_id': ?instance.objekId,
      'nilai': instance.nilai,
      'sumber': ?instance.sumber,
    };
