//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/dasbor_kesehatan.dart';
import 'package:smarthaul_api/src/model/dasbor_parkir.dart';
import 'package:smarthaul_api/src/model/dasbor_sinkron.dart';
import 'package:smarthaul_api/src/model/haul.dart';
import 'package:smarthaul_api/src/model/dasbor_relawan.dart';
import 'package:smarthaul_api/src/model/dasbor_laporan.dart';
import 'package:smarthaul_api/src/model/dasbor_dapur.dart';
import 'package:smarthaul_api/src/model/dasbor_jalur.dart';
import 'package:smarthaul_api/src/model/dasbor_logistik.dart';
import 'package:json_annotation/json_annotation.dart';

part 'dasbor.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Dasbor {
  /// Returns a new [Dasbor] instance.
  Dasbor({

     this.haul,

     this.laporan,

     this.parkir,

     this.relawan,

     this.logistik,

     this.dapur,

     this.kesehatan,

     this.jalur,

     this.sinkron,

     this.diperbaruiAt,
  });

  @JsonKey(
    
    name: r'haul',
    required: false,
    includeIfNull: false,
  )


  final Haul? haul;



  @JsonKey(
    
    name: r'laporan',
    required: false,
    includeIfNull: false,
  )


  final DasborLaporan? laporan;



  @JsonKey(
    
    name: r'parkir',
    required: false,
    includeIfNull: false,
  )


  final DasborParkir? parkir;



  @JsonKey(
    
    name: r'relawan',
    required: false,
    includeIfNull: false,
  )


  final DasborRelawan? relawan;



  @JsonKey(
    
    name: r'logistik',
    required: false,
    includeIfNull: false,
  )


  final DasborLogistik? logistik;



  @JsonKey(
    
    name: r'dapur',
    required: false,
    includeIfNull: false,
  )


  final DasborDapur? dapur;



  @JsonKey(
    
    name: r'kesehatan',
    required: false,
    includeIfNull: false,
  )


  final DasborKesehatan? kesehatan;



  @JsonKey(
    
    name: r'jalur',
    required: false,
    includeIfNull: false,
  )


  final DasborJalur? jalur;



  @JsonKey(
    
    name: r'sinkron',
    required: false,
    includeIfNull: false,
  )


  final DasborSinkron? sinkron;



  @JsonKey(
    
    name: r'diperbarui_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? diperbaruiAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Dasbor &&
      other.haul == haul &&
      other.laporan == laporan &&
      other.parkir == parkir &&
      other.relawan == relawan &&
      other.logistik == logistik &&
      other.dapur == dapur &&
      other.kesehatan == kesehatan &&
      other.jalur == jalur &&
      other.sinkron == sinkron &&
      other.diperbaruiAt == diperbaruiAt;

    @override
    int get hashCode =>
        haul.hashCode +
        laporan.hashCode +
        parkir.hashCode +
        relawan.hashCode +
        logistik.hashCode +
        dapur.hashCode +
        kesehatan.hashCode +
        jalur.hashCode +
        sinkron.hashCode +
        diperbaruiAt.hashCode;

  factory Dasbor.fromJson(Map<String, dynamic> json) => _$DasborFromJson(json);

  Map<String, dynamic> toJson() => _$DasborToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

