//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/kantong_parkir_kapasitas.dart';
import 'package:json_annotation/json_annotation.dart';

part 'dasbor_parkir.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DasborParkir {
  /// Returns a new [DasborParkir] instance.
  DasborParkir({

     this.kpTotal,

     this.kpPenuh,

     this.kpDiAtas90,

     this.terisi,
  });

  @JsonKey(
    
    name: r'kp_total',
    required: false,
    includeIfNull: false,
  )


  final int? kpTotal;



  @JsonKey(
    
    name: r'kp_penuh',
    required: false,
    includeIfNull: false,
  )


  final int? kpPenuh;



  @JsonKey(
    
    name: r'kp_di_atas_90',
    required: false,
    includeIfNull: false,
  )


  final int? kpDiAtas90;



  @JsonKey(
    
    name: r'terisi',
    required: false,
    includeIfNull: false,
  )


  final KantongParkirKapasitas? terisi;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DasborParkir &&
      other.kpTotal == kpTotal &&
      other.kpPenuh == kpPenuh &&
      other.kpDiAtas90 == kpDiAtas90 &&
      other.terisi == terisi;

    @override
    int get hashCode =>
        kpTotal.hashCode +
        kpPenuh.hashCode +
        kpDiAtas90.hashCode +
        terisi.hashCode;

  factory DasborParkir.fromJson(Map<String, dynamic> json) => _$DasborParkirFromJson(json);

  Map<String, dynamic> toJson() => _$DasborParkirToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

