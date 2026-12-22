//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'login_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LoginRequest {
  /// Returns a new [LoginRequest] instance.
  LoginRequest({

    required  this.login,

    required  this.password,

    required  this.perangkat,

     this.captcha,
  });

      /// username atau email
  @JsonKey(
    
    name: r'login',
    required: true,
    includeIfNull: false,
  )


  final String login;



  @JsonKey(
    
    name: r'password',
    required: true,
    includeIfNull: false,
  )


  final String password;



  @JsonKey(
    
    name: r'perangkat',
    required: true,
    includeIfNull: false,
  )


  final String perangkat;



      /// wajib di dasbor web; opsional di aplikasi
  @JsonKey(
    
    name: r'captcha',
    required: false,
    includeIfNull: false,
  )


  final String? captcha;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LoginRequest &&
      other.login == login &&
      other.password == password &&
      other.perangkat == perangkat &&
      other.captcha == captcha;

    @override
    int get hashCode =>
        login.hashCode +
        password.hashCode +
        perangkat.hashCode +
        captcha.hashCode;

  factory LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

