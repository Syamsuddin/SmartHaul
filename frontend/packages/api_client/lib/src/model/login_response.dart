//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/pengguna.dart';
import 'package:json_annotation/json_annotation.dart';

part 'login_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LoginResponse {
  /// Returns a new [LoginResponse] instance.
  LoginResponse({

    required  this.token,

    required  this.pengguna,
  });

  @JsonKey(
    
    name: r'token',
    required: true,
    includeIfNull: false,
  )


  final String token;



  @JsonKey(
    
    name: r'pengguna',
    required: true,
    includeIfNull: false,
  )


  final Pengguna pengguna;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LoginResponse &&
      other.token == token &&
      other.pengguna == pengguna;

    @override
    int get hashCode =>
        token.hashCode +
        pengguna.hashCode;

  factory LoginResponse.fromJson(Map<String, dynamic> json) => _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

