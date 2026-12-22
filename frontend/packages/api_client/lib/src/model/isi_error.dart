//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'isi_error.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class IsiError {
  /// Returns a new [IsiError] instance.
  IsiError({

    required  this.code,

    required  this.message,

     this.details,
  });

      /// Kode domain; daftar di KONTRAK.md
  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



  @JsonKey(
    
    name: r'message',
    required: true,
    includeIfNull: false,
  )


  final String message;



  @JsonKey(
    
    name: r'details',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? details;





    @override
    bool operator ==(Object other) => identical(this, other) || other is IsiError &&
      other.code == code &&
      other.message == message &&
      other.details == details;

    @override
    int get hashCode =>
        code.hashCode +
        message.hashCode +
        details.hashCode;

  factory IsiError.fromJson(Map<String, dynamic> json) => _$IsiErrorFromJson(json);

  Map<String, dynamic> toJson() => _$IsiErrorToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

