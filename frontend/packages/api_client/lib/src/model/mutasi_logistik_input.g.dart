// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mutasi_logistik_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MutasiLogistikInput _$MutasiLogistikInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'MutasiLogistikInput',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'barang_id',
            'arah',
            'jumlah',
            'client_uuid',
            'waktu',
          ],
        );
        final val = MutasiLogistikInput(
          barangId: $checkedConvert('barang_id', (v) => v as String),
          arah: $checkedConvert(
            'arah',
            (v) => $enumDecode(_$MutasiLogistikInputArahEnumEnumMap, v),
          ),
          jumlah: $checkedConvert('jumlah', (v) => v as num),
          sumberDonatur: $checkedConvert('sumber_donatur', (v) => v as String?),
          tujuan: $checkedConvert('tujuan', (v) => v as String?),
          clientUuid: $checkedConvert('client_uuid', (v) => v as String),
          waktu: $checkedConvert('waktu', (v) => DateTime.parse(v as String)),
        );
        return val;
      },
      fieldKeyMap: const {
        'barangId': 'barang_id',
        'sumberDonatur': 'sumber_donatur',
        'clientUuid': 'client_uuid',
      },
    );

Map<String, dynamic> _$MutasiLogistikInputToJson(
  MutasiLogistikInput instance,
) => <String, dynamic>{
  'barang_id': instance.barangId,
  'arah': _$MutasiLogistikInputArahEnumEnumMap[instance.arah]!,
  'jumlah': instance.jumlah,
  'sumber_donatur': ?instance.sumberDonatur,
  'tujuan': ?instance.tujuan,
  'client_uuid': instance.clientUuid,
  'waktu': instance.waktu.toIso8601String(),
};

const _$MutasiLogistikInputArahEnumEnumMap = {
  MutasiLogistikInputArahEnum.masuk: 'masuk',
  MutasiLogistikInputArahEnum.keluar: 'keluar',
};
