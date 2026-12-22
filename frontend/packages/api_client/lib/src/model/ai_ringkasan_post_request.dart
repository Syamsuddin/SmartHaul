//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'ai_ringkasan_post_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AiRingkasanPostRequest {
  /// Returns a new [AiRingkasanPostRequest] instance.
  AiRingkasanPostRequest({

     this.lingkup,

     this.lingkupId,
  });

  @JsonKey(
    
    name: r'lingkup',
    required: false,
    includeIfNull: false,
  )


  final AiRingkasanPostRequestLingkupEnum? lingkup;



  @JsonKey(
    
    name: r'lingkup_id',
    required: false,
    includeIfNull: false,
  )


  final String? lingkupId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AiRingkasanPostRequest &&
      other.lingkup == lingkup &&
      other.lingkupId == lingkupId;

    @override
    int get hashCode =>
        lingkup.hashCode +
        lingkupId.hashCode;

  factory AiRingkasanPostRequest.fromJson(Map<String, dynamic> json) => _$AiRingkasanPostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AiRingkasanPostRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum AiRingkasanPostRequestLingkupEnum {
@JsonValue(r'semua')
semua(r'semua'),
@JsonValue(r'zona_koordinasi')
zonaKoordinasi(r'zona_koordinasi'),
@JsonValue(r'organisasi')
organisasi(r'organisasi');

const AiRingkasanPostRequestLingkupEnum(this.value);

final String value;

@override
String toString() => value;
}


