// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dasbor_logistik.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DasborLogistik _$DasborLogistikFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DasborLogistik', json, ($checkedConvert) {
      final val = DasborLogistik(
        barangDiBawahAmbang: $checkedConvert(
          'barang_di_bawah_ambang',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'barangDiBawahAmbang': 'barang_di_bawah_ambang'});

Map<String, dynamic> _$DasborLogistikToJson(DasborLogistik instance) =>
    <String, dynamic>{'barang_di_bawah_ambang': ?instance.barangDiBawahAmbang};
