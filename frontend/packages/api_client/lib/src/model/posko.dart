//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'posko.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Posko {
  /// Returns a new [Posko] instance.
  Posko({

    required  this.id,

    required  this.zonaKoordinasiId,

     this.nomor,

    required  this.nama,

    required  this.geom,

     this.frekuensiRadio,

    required  this.aktif,

     this.jumlahSubposko,

     this.jumlahRelawanAktif,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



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
    required: true,
    includeIfNull: false,
  )


  final bool aktif;



  @JsonKey(
    
    name: r'jumlah_subposko',
    required: false,
    includeIfNull: false,
  )


  final int? jumlahSubposko;



  @JsonKey(
    
    name: r'jumlah_relawan_aktif',
    required: false,
    includeIfNull: false,
  )


  final int? jumlahRelawanAktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Posko &&
      other.id == id &&
      other.zonaKoordinasiId == zonaKoordinasiId &&
      other.nomor == nomor &&
      other.nama == nama &&
      other.geom == geom &&
      other.frekuensiRadio == frekuensiRadio &&
      other.aktif == aktif &&
      other.jumlahSubposko == jumlahSubposko &&
      other.jumlahRelawanAktif == jumlahRelawanAktif;

    @override
    int get hashCode =>
        id.hashCode +
        zonaKoordinasiId.hashCode +
        (nomor == null ? 0 : nomor.hashCode) +
        nama.hashCode +
        geom.hashCode +
        (frekuensiRadio == null ? 0 : frekuensiRadio.hashCode) +
        aktif.hashCode +
        jumlahSubposko.hashCode +
        jumlahRelawanAktif.hashCode;

  factory Posko.fromJson(Map<String, dynamic> json) => _$PoskoFromJson(json);

  Map<String, dynamic> toJson() => _$PoskoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

