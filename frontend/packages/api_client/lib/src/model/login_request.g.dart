// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('LoginRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['login', 'password', 'perangkat']);
      final val = LoginRequest(
        login: $checkedConvert('login', (v) => v as String),
        password: $checkedConvert('password', (v) => v as String),
        perangkat: $checkedConvert('perangkat', (v) => v as String),
        captcha: $checkedConvert('captcha', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{
      'login': instance.login,
      'password': instance.password,
      'perangkat': instance.perangkat,
      'captcha': ?instance.captcha,
    };
