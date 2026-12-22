//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'ai_ringkasan_post202_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AiRingkasanPost202Response {
  /// Returns a new [AiRingkasanPost202Response] instance.
  AiRingkasanPost202Response({

     this.id,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AiRingkasanPost202Response &&
      other.id == id;

    @override
    int get hashCode =>
        id.hashCode;

  factory AiRingkasanPost202Response.fromJson(Map<String, dynamic> json) => _$AiRingkasanPost202ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AiRingkasanPost202ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

