//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'posko_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PoskoInput {
  /// Returns a new [PoskoInput] instance.
  PoskoInput({

    required  this.zonaKoordinasiId,

     this.nomor,

    required  this.nama,

    required  this.geom,

     this.frekuensiRadio,

     this.aktif,
  });

  @JsonKey(
    
    name: r'zona_koordinasi_id',
    required: true,
    includeIfNull: false,
  )


  final String zonaKoordinasiId;



  @JsonKey(
    
    name: r'nomor',
    required: false,
    includeIfNull: false,
  )


  final int? nomor;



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
    
    name: r'frekuensi_radio',
    required: false,
    includeIfNull: false,
  )


  final String? frekuensiRadio;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PoskoInput &&
      other.zonaKoordinasiId == zonaKoordinasiId &&
      other.nomor == nomor &&
      other.nama == nama &&
      other.geom == geom &&
      other.frekuensiRadio == frekuensiRadio &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        zonaKoordinasiId.hashCode +
        nomor.hashCode +
        nama.hashCode +
        geom.hashCode +
        frekuensiRadio.hashCode +
        aktif.hashCode;

  factory PoskoInput.fromJson(Map<String, dynamic> json) => _$PoskoInputFromJson(json);

  Map<String, dynamic> toJson() => _$PoskoInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

