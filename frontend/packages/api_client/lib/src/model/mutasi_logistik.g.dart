// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mutasi_logistik.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MutasiLogistik _$MutasiLogistikFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'MutasiLogistik',
      json,
      ($checkedConvert) {
        final val = MutasiLogistik(
          id: $checkedConvert('id', (v) => v as String?),
          barangId: $checkedConvert('barang_id', (v) => v as String?),
          arah: $checkedConvert(
            'arah',
            (v) => $enumDecodeNullable(_$MutasiLogistikArahEnumEnumMap, v),
          ),
          jumlah: $checkedConvert('jumlah', (v) => v as num?),
          sumberDonatur: $checkedConvert('sumber_donatur', (v) => v as String?),
          tujuan: $checkedConvert('tujuan', (v) => v as String?),
          clientUuid: $checkedConvert('client_uuid', (v) => v as String?),
          waktu: $checkedConvert(
            'waktu',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          penggunaId: $checkedConvert('pengguna_id', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'barangId': 'barang_id',
        'sumberDonatur': 'sumber_donatur',
        'clientUuid': 'client_uuid',
        'penggunaId': 'pengguna_id',
      },
    );

Map<String, dynamic> _$MutasiLogistikToJson(MutasiLogistik instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'barang_id': ?instance.barangId,
      'arah': ?_$MutasiLogistikArahEnumEnumMap[instance.arah],
      'jumlah': ?instance.jumlah,
      'sumber_donatur': ?instance.sumberDonatur,
      'tujuan': ?instance.tujuan,
      'client_uuid': ?instance.clientUuid,
      'waktu': ?instance.waktu?.toIso8601String(),
      'pengguna_id': ?instance.penggunaId,
    };

const _$MutasiLogistikArahEnumEnumMap = {
  MutasiLogistikArahEnum.masuk: 'masuk',
  MutasiLogistikArahEnum.keluar: 'keluar',
};
