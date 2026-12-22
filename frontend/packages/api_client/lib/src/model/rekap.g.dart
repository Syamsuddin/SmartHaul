// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rekap.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Rekap _$RekapFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Rekap', json, ($checkedConvert) {
      final val = Rekap(
        kelompok: $checkedConvert('kelompok', (v) => v as String?),
        baris: $checkedConvert(
          'baris',
          (v) => (v as List<dynamic>?)
              ?.map((e) => RekapBarisInner.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$RekapToJson(Rekap instance) => <String, dynamic>{
  'kelompok': ?instance.kelompok,
  'baris': ?instance.baris?.map((e) => e.toJson()).toList(),
};
