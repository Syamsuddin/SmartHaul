// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relawan_id_verifikasi_post_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelawanIdVerifikasiPostRequest _$RelawanIdVerifikasiPostRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RelawanIdVerifikasiPostRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['keputusan']);
  final val = RelawanIdVerifikasiPostRequest(
    keputusan: $checkedConvert(
      'keputusan',
      (v) =>
          $enumDecode(_$RelawanIdVerifikasiPostRequestKeputusanEnumEnumMap, v),
    ),
    catatan: $checkedConvert('catatan', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$RelawanIdVerifikasiPostRequestToJson(
  RelawanIdVerifikasiPostRequest instance,
) => <String, dynamic>{
  'keputusan':
      _$RelawanIdVerifikasiPostRequestKeputusanEnumEnumMap[instance.keputusan]!,
  'catatan': ?instance.catatan,
};

const _$RelawanIdVerifikasiPostRequestKeputusanEnumEnumMap = {
  RelawanIdVerifikasiPostRequestKeputusanEnum.aktif: 'aktif',
  RelawanIdVerifikasiPostRequestKeputusanEnum.ditolak: 'ditolak',
};
