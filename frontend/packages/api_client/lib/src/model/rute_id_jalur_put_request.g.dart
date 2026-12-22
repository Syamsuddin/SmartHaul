// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rute_id_jalur_put_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RuteIdJalurPutRequest _$RuteIdJalurPutRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RuteIdJalurPutRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['jalur']);
  final val = RuteIdJalurPutRequest(
    jalur: $checkedConvert(
      'jalur',
      (v) => (v as List<dynamic>)
          .map(
            (e) => RuteIdJalurPutRequestJalurInner.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$RuteIdJalurPutRequestToJson(
  RuteIdJalurPutRequest instance,
) => <String, dynamic>{'jalur': instance.jalur.map((e) => e.toJson()).toList()};
