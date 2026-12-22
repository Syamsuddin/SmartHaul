// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mutasi_parkir_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MutasiParkirInput _$MutasiParkirInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'MutasiParkirInput',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'arah',
            'jenis',
            'jumlah',
            'client_uuid',
            'waktu',
          ],
        );
        final val = MutasiParkirInput(
          arah: $checkedConvert(
            'arah',
            (v) => $enumDecode(_$MutasiParkirInputArahEnumEnumMap, v),
          ),
          jenis: $checkedConvert(
            'jenis',
            (v) => $enumDecode(_$JenisKendaraanEnumMap, v),
          ),
          jumlah: $checkedConvert('jumlah', (v) => (v as num).toInt()),
          zonaStikerId: $checkedConvert('zona_stiker_id', (v) => v as String?),
          clientUuid: $checkedConvert('client_uuid', (v) => v as String),
          waktu: $checkedConvert('waktu', (v) => DateTime.parse(v as String)),
        );
        return val;
      },
      fieldKeyMap: const {
        'zonaStikerId': 'zona_stiker_id',
        'clientUuid': 'client_uuid',
      },
    );

Map<String, dynamic> _$MutasiParkirInputToJson(MutasiParkirInput instance) =>
    <String, dynamic>{
      'arah': _$MutasiParkirInputArahEnumEnumMap[instance.arah]!,
      'jenis': _$JenisKendaraanEnumMap[instance.jenis]!,
      'jumlah': instance.jumlah,
      'zona_stiker_id': ?instance.zonaStikerId,
      'client_uuid': instance.clientUuid,
      'waktu': instance.waktu.toIso8601String(),
    };

const _$MutasiParkirInputArahEnumEnumMap = {
  MutasiParkirInputArahEnum.masuk: 'masuk',
  MutasiParkirInputArahEnum.keluar: 'keluar',
};

const _$JenisKendaraanEnumMap = {
  JenisKendaraan.bus: 'bus',
  JenisKendaraan.r4: 'r4',
  JenisKendaraan.r2: 'r2',
};
