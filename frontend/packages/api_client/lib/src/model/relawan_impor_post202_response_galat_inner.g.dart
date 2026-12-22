// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relawan_impor_post202_response_galat_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelawanImporPost202ResponseGalatInner
_$RelawanImporPost202ResponseGalatInnerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RelawanImporPost202ResponseGalatInner', json, (
      $checkedConvert,
    ) {
      final val = RelawanImporPost202ResponseGalatInner(
        baris: $checkedConvert('baris', (v) => (v as num?)?.toInt()),
        pesan: $checkedConvert('pesan', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$RelawanImporPost202ResponseGalatInnerToJson(
  RelawanImporPost202ResponseGalatInner instance,
) => <String, dynamic>{'baris': ?instance.baris, 'pesan': ?instance.pesan};
