// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kunjungan_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KunjunganInput _$KunjunganInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'KunjunganInput',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['jam', 'jumlah', 'client_uuid']);
        final val = KunjunganInput(
          jam: $checkedConvert('jam', (v) => DateTime.parse(v as String)),
          jumlah: $checkedConvert('jumlah', (v) => (v as num).toInt()),
          kategoriKeluhan: $checkedConvert(
            'kategori_keluhan',
            (v) => v as String?,
          ),
          dirujuk: $checkedConvert('dirujuk', (v) => (v as num?)?.toInt()),
          clientUuid: $checkedConvert('client_uuid', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'kategoriKeluhan': 'kategori_keluhan',
        'clientUuid': 'client_uuid',
      },
    );

Map<String, dynamic> _$KunjunganInputToJson(KunjunganInput instance) =>
    <String, dynamic>{
      'jam': instance.jam.toIso8601String(),
      'jumlah': instance.jumlah,
      'kategori_keluhan': ?instance.kategoriKeluhan,
      'dirujuk': ?instance.dirujuk,
      'client_uuid': instance.clientUuid,
    };
