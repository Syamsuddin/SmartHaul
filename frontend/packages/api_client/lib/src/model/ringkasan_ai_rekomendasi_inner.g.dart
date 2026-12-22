// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ringkasan_ai_rekomendasi_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RingkasanAiRekomendasiInner _$RingkasanAiRekomendasiInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RingkasanAiRekomendasiInner', json, ($checkedConvert) {
  final val = RingkasanAiRekomendasiInner(
    teks: $checkedConvert('teks', (v) => v as String?),
    modul: $checkedConvert('modul', (v) => v as String?),
    objekId: $checkedConvert('objek_id', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'objekId': 'objek_id'});

Map<String, dynamic> _$RingkasanAiRekomendasiInnerToJson(
  RingkasanAiRekomendasiInner instance,
) => <String, dynamic>{
  'teks': ?instance.teks,
  'modul': ?instance.modul,
  'objek_id': ?instance.objekId,
};
