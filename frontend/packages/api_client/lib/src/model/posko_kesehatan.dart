//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'posko_kesehatan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PoskoKesehatan {
  /// Returns a new [PoskoKesehatan] instance.
  PoskoKesehatan({

    required  this.id,

     this.haulId,

     this.organisasiId,

    required  this.nama,

    required  this.geom,

     this.nakes,

     this.ambulans,

     this.kunjunganHariIni,

     this.dirujukHariIni,

     this.idTimInduk,

     this.aktif,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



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
    
    name: r'kunjungan_hari_ini',
    required: false,
    includeIfNull: false,
  )


  final int? kunjunganHariIni;



  @JsonKey(
    
    name: r'dirujuk_hari_ini',
    required: false,
    includeIfNull: false,
  )


  final int? dirujukHariIni;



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
    bool operator ==(Object other) => identical(this, other) || other is PoskoKesehatan &&
      other.id == id &&
      other.haulId == haulId &&
      other.organisasiId == organisasiId &&
      other.nama == nama &&
      other.geom == geom &&
      other.nakes == nakes &&
      other.ambulans == ambulans &&
      other.kunjunganHariIni == kunjunganHariIni &&
      other.dirujukHariIni == dirujukHariIni &&
      other.idTimInduk == idTimInduk &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        (organisasiId == null ? 0 : organisasiId.hashCode) +
        nama.hashCode +
        geom.hashCode +
        nakes.hashCode +
        ambulans.hashCode +
        kunjunganHariIni.hashCode +
        dirujukHariIni.hashCode +
        (idTimInduk == null ? 0 : idTimInduk.hashCode) +
        aktif.hashCode;

  factory PoskoKesehatan.fromJson(Map<String, dynamic> json) => _$PoskoKesehatanFromJson(json);

  Map<String, dynamic> toJson() => _$PoskoKesehatanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

