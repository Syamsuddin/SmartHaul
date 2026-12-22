//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'dasbor_relawan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DasborRelawan {
  /// Returns a new [DasborRelawan] instance.
  DasborRelawan({

     this.aktif,

     this.checkinHariIni,

     this.penugasanAktif,
  });

  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final int? aktif;



  @JsonKey(
    
    name: r'checkin_hari_ini',
    required: false,
    includeIfNull: false,
  )


  final int? checkinHariIni;



  @JsonKey(
    
    name: r'penugasan_aktif',
    required: false,
    includeIfNull: false,
  )


  final int? penugasanAktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DasborRelawan &&
      other.aktif == aktif &&
      other.checkinHariIni == checkinHariIni &&
      other.penugasanAktif == penugasanAktif;

    @override
    int get hashCode =>
        aktif.hashCode +
        checkinHariIni.hashCode +
        penugasanAktif.hashCode;

  factory DasborRelawan.fromJson(Map<String, dynamic> json) => _$DasborRelawanFromJson(json);

  Map<String, dynamic> toJson() => _$DasborRelawanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

