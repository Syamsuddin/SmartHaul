//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:smarthaul_api/src/model/polygon.dart';
import 'package:smarthaul_api/src/model/kantong_parkir_kapasitas.dart';
import 'package:json_annotation/json_annotation.dart';

part 'kantong_parkir_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class KantongParkirInput {
  /// Returns a new [KantongParkirInput] instance.
  KantongParkirInput({

    required  this.haulId,

    required  this.kode,

    required  this.nama,

    required  this.zonaStikerId,

     this.persimpanganAksesId,

     this.geom,

    required  this.titik,

     this.jarakKm,

     this.shuttle,

     this.idTimInduk,

    required  this.kapasitas,

     this.aktif,
  });

  @JsonKey(
    
    name: r'haul_id',
    required: true,
    includeIfNull: false,
  )


  final String haulId;



  @JsonKey(
    
    name: r'kode',
    required: true,
    includeIfNull: false,
  )


  final String kode;



  @JsonKey(
    
    name: r'nama',
    required: true,
    includeIfNull: false,
  )


  final String nama;



  @JsonKey(
    
    name: r'zona_stiker_id',
    required: true,
    includeIfNull: false,
  )


  final String zonaStikerId;



  @JsonKey(
    
    name: r'persimpangan_akses_id',
    required: false,
    includeIfNull: false,
  )


  final String? persimpanganAksesId;



  @JsonKey(
    
    name: r'geom',
    required: false,
    includeIfNull: false,
  )


  final Polygon? geom;



  @JsonKey(
    
    name: r'titik',
    required: true,
    includeIfNull: false,
  )


  final Point titik;



  @JsonKey(
    
    name: r'jarak_km',
    required: false,
    includeIfNull: false,
  )


  final num? jarakKm;



  @JsonKey(
    
    name: r'shuttle',
    required: false,
    includeIfNull: false,
  )


  final bool? shuttle;



  @JsonKey(
    
    name: r'id_tim_induk',
    required: false,
    includeIfNull: false,
  )


  final String? idTimInduk;



  @JsonKey(
    
    name: r'kapasitas',
    required: true,
    includeIfNull: false,
  )


  final KantongParkirKapasitas kapasitas;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is KantongParkirInput &&
      other.haulId == haulId &&
      other.kode == kode &&
      other.nama == nama &&
      other.zonaStikerId == zonaStikerId &&
      other.persimpanganAksesId == persimpanganAksesId &&
      other.geom == geom &&
      other.titik == titik &&
      other.jarakKm == jarakKm &&
      other.shuttle == shuttle &&
      other.idTimInduk == idTimInduk &&
      other.kapasitas == kapasitas &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        haulId.hashCode +
        kode.hashCode +
        nama.hashCode +
        zonaStikerId.hashCode +
        persimpanganAksesId.hashCode +
        geom.hashCode +
        titik.hashCode +
        jarakKm.hashCode +
        shuttle.hashCode +
        idTimInduk.hashCode +
        kapasitas.hashCode +
        aktif.hashCode;

  factory KantongParkirInput.fromJson(Map<String, dynamic> json) => _$KantongParkirInputFromJson(json);

  Map<String, dynamic> toJson() => _$KantongParkirInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

