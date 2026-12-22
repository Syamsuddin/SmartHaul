//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'rute_id_jalur_put_request_jalur_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RuteIdJalurPutRequestJalurInner {
  /// Returns a new [RuteIdJalurPutRequestJalurInner] instance.
  RuteIdJalurPutRequestJalurInner({

    required  this.jalurId,

    required  this.arah,
  });

  @JsonKey(
    
    name: r'jalur_id',
    required: true,
    includeIfNull: false,
  )


  final String jalurId;



  @JsonKey(
    
    name: r'arah',
    required: true,
    includeIfNull: false,
  )


  final RuteIdJalurPutRequestJalurInnerArahEnum arah;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RuteIdJalurPutRequestJalurInner &&
      other.jalurId == jalurId &&
      other.arah == arah;

    @override
    int get hashCode =>
        jalurId.hashCode +
        arah.hashCode;

  factory RuteIdJalurPutRequestJalurInner.fromJson(Map<String, dynamic> json) => _$RuteIdJalurPutRequestJalurInnerFromJson(json);

  Map<String, dynamic> toJson() => _$RuteIdJalurPutRequestJalurInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum RuteIdJalurPutRequestJalurInnerArahEnum {
@JsonValue(r'searah')
searah(r'searah'),
@JsonValue(r'berlawanan')
berlawanan(r'berlawanan');

const RuteIdJalurPutRequestJalurInnerArahEnum(this.value);

final String value;

@override
String toString() => value;
}


