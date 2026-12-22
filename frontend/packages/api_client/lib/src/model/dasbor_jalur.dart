//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'dasbor_jalur.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DasborJalur {
  /// Returns a new [DasborJalur] instance.
  DasborJalur({

     this.macet,

     this.ditutup,
  });

  @JsonKey(
    
    name: r'macet',
    required: false,
    includeIfNull: false,
  )


  final int? macet;



  @JsonKey(
    
    name: r'ditutup',
    required: false,
    includeIfNull: false,
  )


  final int? ditutup;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DasborJalur &&
      other.macet == macet &&
      other.ditutup == ditutup;

    @override
    int get hashCode =>
        macet.hashCode +
        ditutup.hashCode;

  factory DasborJalur.fromJson(Map<String, dynamic> json) => _$DasborJalurFromJson(json);

  Map<String, dynamic> toJson() => _$DasborJalurToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

