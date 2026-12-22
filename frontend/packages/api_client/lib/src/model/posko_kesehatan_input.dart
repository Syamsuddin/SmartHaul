//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'posko_kesehatan_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PoskoKesehatanInput {
  /// Returns a new [PoskoKesehatanInput] instance.
  PoskoKesehatanInput({

     this.haulId,

     this.organisasiId,

    required  this.nama,

    required  this.geom,

     this.nakes,

     this.ambulans,

     this.idTimInduk,

     this.aktif,
  });

  @JsonKey(
    
    name: r'haul_id',
    required: false,
    includeIfNull: false,
  )


  final String? haulId;



  @JsonKey(
    
    name: r'organisasi_id',
    required: false,
    includeIfNull: false,
  )


  final String? organisasiId;



  @JsonKey(
    
    name: r'nama',
    required: true,
    includeIfNull: false,
  )


  final String nama;



  @JsonKey(
    
    name: r'geom',
    required: true,
    includeIfNull: false,
  )


  final Point geom;



  @JsonKey(
    
    name: r'nakes',
    required: false,
    includeIfNull: false,
  )


  final int? nakes;



  @JsonKey(
    
    name: r'ambulans',
    required: false,
    includeIfNull: false,
  )


  final int? ambulans;



  @JsonKey(
    
    name: r'id_tim_induk',
    required: false,
    includeIfNull: false,
  )


  final String? idTimInduk;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PoskoKesehatanInput &&
      other.haulId == haulId &&
      other.organisasiId == organisasiId &&
      other.nama == nama &&
      other.geom == geom &&
      other.nakes == nakes &&
      other.ambulans == ambulans &&
      other.idTimInduk == idTimInduk &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        haulId.hashCode +
        organisasiId.hashCode +
        nama.hashCode +
        geom.hashCode +
        nakes.hashCode +
        ambulans.hashCode +
        idTimInduk.hashCode +
        aktif.hashCode;

  factory PoskoKesehatanInput.fromJson(Map<String, dynamic> json) => _$PoskoKesehatanInputFromJson(json);

  Map<String, dynamic> toJson() => _$PoskoKesehatanInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

