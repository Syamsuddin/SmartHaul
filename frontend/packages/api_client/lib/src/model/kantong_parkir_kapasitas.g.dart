// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kantong_parkir_kapasitas.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KantongParkirKapasitas _$KantongParkirKapasitasFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('KantongParkirKapasitas', json, ($checkedConvert) {
  final val = KantongParkirKapasitas(
    bus: $checkedConvert('bus', (v) => (v as num?)?.toInt()),
    r4: $checkedConvert('r4', (v) => (v as num?)?.toInt()),
    r2: $checkedConvert('r2', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$KantongParkirKapasitasToJson(
  KantongParkirKapasitas instance,
) => <String, dynamic>{
  'bus': ?instance.bus,
  'r4': ?instance.r4,
  'r2': ?instance.r2,
};
