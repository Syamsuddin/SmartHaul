// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pengumuman_id_terbitkan_post_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PengumumanIdTerbitkanPostRequest _$PengumumanIdTerbitkanPostRequestFromJson(
  Map<String, dynamic> json,
) =>
    $checkedCreate('PengumumanIdTerbitkanPostRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['konfirmasi']);
      final val = PengumumanIdTerbitkanPostRequest(
        konfirmasi: $checkedConvert('konfirmasi', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$PengumumanIdTerbitkanPostRequestToJson(
  PengumumanIdTerbitkanPostRequest instance,
) => <String, dynamic>{'konfirmasi': instance.konfirmasi};
