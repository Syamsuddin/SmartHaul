//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'rute_jalur_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RuteJalurInner {
  /// Returns a new [RuteJalurInner] instance.
  RuteJalurInner({

     this.urutan,

     this.jalurId,

     this.kode,

     this.arah,
  });

  @JsonKey(
    
    name: r'urutan',
    required: false,
    includeIfNull: false,
  )


  final int? urutan;



  @JsonKey(
    
    name: r'jalur_id',
    required: false,
    includeIfNull: false,
  )


  final String? jalurId;



  @JsonKey(
    
    name: r'kode',
    required: false,
    includeIfNull: false,
  )


  final String? kode;



  @JsonKey(
    
    name: r'arah',
    required: false,
    includeIfNull: false,
  )


  final RuteJalurInnerArahEnum? arah;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RuteJalurInner &&
      other.urutan == urutan &&
      other.jalurId == jalurId &&
      other.kode == kode &&
      other.arah == arah;

    @override
    int get hashCode =>
        urutan.hashCode +
        jalurId.hashCode +
        kode.hashCode +
        arah.hashCode;

  factory RuteJalurInner.fromJson(Map<String, dynamic> json) => _$RuteJalurInnerFromJson(json);

  Map<String, dynamic> toJson() => _$RuteJalurInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum RuteJalurInnerArahEnum {
@JsonValue(r'searah')
searah(r'searah'),
@JsonValue(r'berlawanan')
berlawanan(r'berlawanan');

const RuteJalurInnerArahEnum(this.value);

final String value;

@override
String toString() => value;
}


