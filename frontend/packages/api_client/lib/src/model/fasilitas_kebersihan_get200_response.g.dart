// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fasilitas_kebersihan_get200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FasilitasKebersihanGet200Response _$FasilitasKebersihanGet200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FasilitasKebersihanGet200Response', json, (
  $checkedConvert,
) {
  final val = FasilitasKebersihanGet200Response(
    data: $checkedConvert(
      'data',
      (v) => (v as List<dynamic>?)
          ?.map((e) => FasilitasKebersihan.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$FasilitasKebersihanGet200ResponseToJson(
  FasilitasKebersihanGet200Response instance,
) => <String, dynamic>{'data': ?instance.data?.map((e) => e.toJson()).toList()};
