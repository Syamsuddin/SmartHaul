//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'publik_chat_post_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PublikChatPostRequest {
  /// Returns a new [PublikChatPostRequest] instance.
  PublikChatPostRequest({

    required  this.pesan,

     this.sesi,
  });

  @JsonKey(
    
    name: r'pesan',
    required: true,
    includeIfNull: false,
  )


  final String pesan;



  @JsonKey(
    
    name: r'sesi',
    required: false,
    includeIfNull: false,
  )


  final String? sesi;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PublikChatPostRequest &&
      other.pesan == pesan &&
      other.sesi == sesi;

    @override
    int get hashCode =>
        pesan.hashCode +
        sesi.hashCode;

  factory PublikChatPostRequest.fromJson(Map<String, dynamic> json) => _$PublikChatPostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PublikChatPostRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

