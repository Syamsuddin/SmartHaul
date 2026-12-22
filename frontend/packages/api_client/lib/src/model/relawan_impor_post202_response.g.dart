// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relawan_impor_post202_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelawanImporPost202Response _$RelawanImporPost202ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RelawanImporPost202Response', json, ($checkedConvert) {
  final val = RelawanImporPost202Response(
    diterima: $checkedConvert('diterima', (v) => (v as num?)?.toInt()),
    ditolak: $checkedConvert('ditolak', (v) => (v as num?)?.toInt()),
    galat: $checkedConvert(
      'galat',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => RelawanImporPost202ResponseGalatInner.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$RelawanImporPost202ResponseToJson(
  RelawanImporPost202Response instance,
) => <String, dynamic>{
  'diterima': ?instance.diterima,
  'ditolak': ?instance.ditolak,
  'galat': ?instance.galat?.map((e) => e.toJson()).toList(),
};
