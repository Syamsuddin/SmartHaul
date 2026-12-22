//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'publik_chat_post200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PublikChatPost200Response {
  /// Returns a new [PublikChatPost200Response] instance.
  PublikChatPost200Response({

    required  this.jawaban,

     this.sumber,

     this.arahkanKePosko,
  });

  @JsonKey(
    
    name: r'jawaban',
    required: true,
    includeIfNull: false,
  )


  final String jawaban;



  @JsonKey(
    
    name: r'sumber',
    required: false,
    includeIfNull: false,
  )


  final List<String>? sumber;



  @JsonKey(
    
    name: r'arahkan_ke_posko',
    required: false,
    includeIfNull: false,
  )


  final bool? arahkanKePosko;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PublikChatPost200Response &&
      other.jawaban == jawaban &&
      other.sumber == sumber &&
      other.arahkanKePosko == arahkanKePosko;

    @override
    int get hashCode =>
        jawaban.hashCode +
        sumber.hashCode +
        arahkanKePosko.hashCode;

  factory PublikChatPost200Response.fromJson(Map<String, dynamic> json) => _$PublikChatPost200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PublikChatPost200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

