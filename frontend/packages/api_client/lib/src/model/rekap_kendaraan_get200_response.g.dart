// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rekap_kendaraan_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RekapKendaraanGet200Response _$RekapKendaraanGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RekapKendaraanGet200Response', json, ($checkedConvert) {
  final val = RekapKendaraanGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => RekapKendaraan.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$RekapKendaraanGet200ResponseToJson(
  RekapKendaraanGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
