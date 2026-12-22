//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:smarthaul_api/src/model/polygon.dart';
import 'package:smarthaul_api/src/model/kantong_parkir_kapasitas.dart';
import 'package:json_annotation/json_annotation.dart';

part 'kantong_parkir.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class KantongParkir {
  /// Returns a new [KantongParkir] instance.
  KantongParkir({

    required  this.id,

    required  this.haulId,

    required  this.kode,

    required  this.nama,

    required  this.zonaStikerId,

     this.persimpanganAksesId,

     this.geom,

     this.titik,

     this.jarakKm,

     this.shuttle,

     this.idTimInduk,

    required  this.kapasitas,

    required  this.terisi,

     this.persenTerisi,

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
    required: false,
    includeIfNull: false,
  )


  final Point? titik;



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



      /// id posko parkir di portal lama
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
    
    name: r'terisi',
    required: true,
    includeIfNull: false,
  )


  final KantongParkirKapasitas terisi;



  @JsonKey(
    
    name: r'persen_terisi',
    required: false,
    includeIfNull: false,
  )


  final int? persenTerisi;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is KantongParkir &&
      other.id == id &&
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
      other.terisi == terisi &&
      other.persenTerisi == persenTerisi &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        kode.hashCode +
        nama.hashCode +
        zonaStikerId.hashCode +
        (persimpanganAksesId == null ? 0 : persimpanganAksesId.hashCode) +
        (geom == null ? 0 : geom.hashCode) +
        titik.hashCode +
        (jarakKm == null ? 0 : jarakKm.hashCode) +
        shuttle.hashCode +
        (idTimInduk == null ? 0 : idTimInduk.hashCode) +
        kapasitas.hashCode +
        terisi.hashCode +
        persenTerisi.hashCode +
        aktif.hashCode;

  factory KantongParkir.fromJson(Map<String, dynamic> json) => _$KantongParkirFromJson(json);

  Map<String, dynamic> toJson() => _$KantongParkirToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

