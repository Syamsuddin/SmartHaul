// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_historis.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DataHistoris _$DataHistorisFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DataHistoris', json, ($checkedConvert) {
      final val = DataHistoris(
        id: $checkedConvert('id', (v) => v as String?),
        haulId: $checkedConvert('haul_id', (v) => v as String?),
        metrik: $checkedConvert('metrik', (v) => v as String?),
        objekId: $checkedConvert('objek_id', (v) => v as String?),
        nilai: $checkedConvert('nilai', (v) => v as num?),
        sumber: $checkedConvert('sumber', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'haulId': 'haul_id', 'objekId': 'objek_id'});

Map<String, dynamic> _$DataHistorisToJson(DataHistoris instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'haul_id': ?instance.haulId,
      'metrik': ?instance.metrik,
      'objek_id': ?instance.objekId,
      'nilai': ?instance.nilai,
      'sumber': ?instance.sumber,
    };
