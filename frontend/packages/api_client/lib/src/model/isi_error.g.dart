// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isi_error.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IsiError _$IsiErrorFromJson(Map<String, dynamic> json) =>
    $checkedCreate('IsiError', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['code', 'message']);
      final val = IsiError(
        code: $checkedConvert('code', (v) => v as String),
        message: $checkedConvert('message', (v) => v as String),
        details: $checkedConvert(
          'details',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as Object),
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$IsiErrorToJson(IsiError instance) => <String, dynamic>{
  'code': instance.code,
  'message': instance.message,
  'details': ?instance.details,
};
