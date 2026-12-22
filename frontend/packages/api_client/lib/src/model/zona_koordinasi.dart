//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'zona_koordinasi.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ZonaKoordinasi {
  /// Returns a new [ZonaKoordinasi] instance.
  ZonaKoordinasi({

    required  this.id,

    required  this.haulId,

    required  this.nomor,

    required  this.nama,

     this.frekuensiRadio,

     this.area,

     this.keterangan,

     this.jumlahPosko,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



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



  @JsonKey(
    
    name: r'jumlah_posko',
    required: false,
    includeIfNull: false,
  )


  final int? jumlahPosko;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ZonaKoordinasi &&
      other.id == id &&
      other.haulId == haulId &&
      other.nomor == nomor &&
      other.nama == nama &&
      other.frekuensiRadio == frekuensiRadio &&
      other.area == area &&
      other.keterangan == keterangan &&
      other.jumlahPosko == jumlahPosko;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        nomor.hashCode +
        nama.hashCode +
        (frekuensiRadio == null ? 0 : frekuensiRadio.hashCode) +
        (area == null ? 0 : area.hashCode) +
        (keterangan == null ? 0 : keterangan.hashCode) +
        jumlahPosko.hashCode;

  factory ZonaKoordinasi.fromJson(Map<String, dynamic> json) => _$ZonaKoordinasiFromJson(json);

  Map<String, dynamic> toJson() => _$ZonaKoordinasiToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

