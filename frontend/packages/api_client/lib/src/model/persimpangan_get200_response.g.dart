// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'persimpangan_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PersimpanganGet200Response _$PersimpanganGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PersimpanganGet200Response', json, ($checkedConvert) {
  final val = PersimpanganGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => Persimpangan.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$PersimpanganGet200ResponseToJson(
  PersimpanganGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
