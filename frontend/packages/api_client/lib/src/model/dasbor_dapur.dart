//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'dasbor_dapur.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DasborDapur {
  /// Returns a new [DasborDapur] instance.
  DasborDapur({

     this.porsiMasak,

     this.porsiSalur,
  });

  @JsonKey(
    
    name: r'porsi_masak',
    required: false,
    includeIfNull: false,
  )


  final int? porsiMasak;



  @JsonKey(
    
    name: r'porsi_salur',
    required: false,
    includeIfNull: false,
  )


  final int? porsiSalur;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DasborDapur &&
      other.porsiMasak == porsiMasak &&
      other.porsiSalur == porsiSalur;

    @override
    int get hashCode =>
        porsiMasak.hashCode +
        porsiSalur.hashCode;

  factory DasborDapur.fromJson(Map<String, dynamic> json) => _$DasborDapurFromJson(json);

  Map<String, dynamic> toJson() => _$DasborDapurToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

