//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'zona_koordinasi_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ZonaKoordinasiInput {
  /// Returns a new [ZonaKoordinasiInput] instance.
  ZonaKoordinasiInput({

    required  this.haulId,

    required  this.nomor,

    required  this.nama,

     this.frekuensiRadio,

     this.area,

     this.keterangan,
  });

  @JsonKey(
    
    name: r'haul_id',
    required: true,
    includeIfNull: false,
  )


  final String haulId;



  @JsonKey(
    
    name: r'nomor',
    required: true,
    includeIfNull: false,
  )


  final int nomor;



  @JsonKey(
    
    name: r'nama',
    required: true,
    includeIfNull: false,
  )


  final String nama;



  @JsonKey(
    
    name: r'frekuensi_radio',
    required: false,
    includeIfNull: false,
  )


  final String? frekuensiRadio;



  @JsonKey(
    
    name: r'area',
    required: false,
    includeIfNull: false,
  )


  final String? area;



  @JsonKey(
    
    name: r'keterangan',
    required: false,
    includeIfNull: false,
  )


  final String? keterangan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ZonaKoordinasiInput &&
      other.haulId == haulId &&
      other.nomor == nomor &&
      other.nama == nama &&
      other.frekuensiRadio == frekuensiRadio &&
      other.area == area &&
      other.keterangan == keterangan;

    @override
    int get hashCode =>
        haulId.hashCode +
        nomor.hashCode +
        nama.hashCode +
        frekuensiRadio.hashCode +
        area.hashCode +
        keterangan.hashCode;

  factory ZonaKoordinasiInput.fromJson(Map<String, dynamic> json) => _$ZonaKoordinasiInputFromJson(json);

  Map<String, dynamic> toJson() => _$ZonaKoordinasiInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

