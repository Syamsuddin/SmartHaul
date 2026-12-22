// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dasbor_sinkron.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DasborSinkron _$DasborSinkronFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'DasborSinkron',
      json,
      ($checkedConvert) {
        final val = DasborSinkron(
          perangkatTertunda: $checkedConvert(
            'perangkat_tertunda',
            (v) => (v as num?)?.toInt(),
          ),
          itemTertunda: $checkedConvert(
            'item_tertunda',
            (v) => (v as num?)?.toInt(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'perangkatTertunda': 'perangkat_tertunda',
        'itemTertunda': 'item_tertunda',
      },
    );

Map<String, dynamic> _$DasborSinkronToJson(DasborSinkron instance) =>
    <String, dynamic>{
      'perangkat_tertunda': ?instance.perangkatTertunda,
      'item_tertunda': ?instance.itemTertunda,
    };
