//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subposko.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Subposko {
  /// Returns a new [Subposko] instance.
  Subposko({

    required  this.id,

    required  this.poskoId,

     this.zonaKoordinasiId,

     this.nomor,

    required  this.nama,

     this.lokasi,

     this.geom,

     this.frekuensiRadio,

     this.lingkup,

     this.luarDaerah,

     this.isPoskoTerluar,

     this.bolehPerempuan,

     this.kecamatanId,

     this.desaId,

     this.keterangan,

    required  this.aktif,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'posko_id',
    required: true,
    includeIfNull: false,
  )


  final String poskoId;



  @JsonKey(
    
    name: r'zona_koordinasi_id',
    required: false,
    includeIfNull: false,
  )


  final String? zonaKoordinasiId;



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
    
    name: r'lokasi',
    required: false,
    includeIfNull: false,
  )


  final String? lokasi;



  @JsonKey(
    
    name: r'geom',
    required: false,
    includeIfNull: false,
  )


  final Point? geom;



  @JsonKey(
    
    name: r'frekuensi_radio',
    required: false,
    includeIfNull: false,
  )


  final String? frekuensiRadio;



  @JsonKey(
    
    name: r'lingkup',
    required: false,
    includeIfNull: false,
  )


  final String? lingkup;



  @JsonKey(
    
    name: r'luar_daerah',
    required: false,
    includeIfNull: false,
  )


  final bool? luarDaerah;



  @JsonKey(
    
    name: r'is_posko_terluar',
    required: false,
    includeIfNull: false,
  )


  final bool? isPoskoTerluar;



  @JsonKey(
    
    name: r'boleh_perempuan',
    required: false,
    includeIfNull: false,
  )


  final bool? bolehPerempuan;



  @JsonKey(
    
    name: r'kecamatan_id',
    required: false,
    includeIfNull: false,
  )


  final String? kecamatanId;



  @JsonKey(
    
    name: r'desa_id',
    required: false,
    includeIfNull: false,
  )


  final String? desaId;



  @JsonKey(
    
    name: r'keterangan',
    required: false,
    includeIfNull: false,
  )


  final String? keterangan;



  @JsonKey(
    
    name: r'aktif',
    required: true,
    includeIfNull: false,
  )


  final bool aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Subposko &&
      other.id == id &&
      other.poskoId == poskoId &&
      other.zonaKoordinasiId == zonaKoordinasiId &&
      other.nomor == nomor &&
      other.nama == nama &&
      other.lokasi == lokasi &&
      other.geom == geom &&
      other.frekuensiRadio == frekuensiRadio &&
      other.lingkup == lingkup &&
      other.luarDaerah == luarDaerah &&
      other.isPoskoTerluar == isPoskoTerluar &&
      other.bolehPerempuan == bolehPerempuan &&
      other.kecamatanId == kecamatanId &&
      other.desaId == desaId &&
      other.keterangan == keterangan &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        id.hashCode +
        poskoId.hashCode +
        (zonaKoordinasiId == null ? 0 : zonaKoordinasiId.hashCode) +
        (nomor == null ? 0 : nomor.hashCode) +
        nama.hashCode +
        (lokasi == null ? 0 : lokasi.hashCode) +
        (geom == null ? 0 : geom.hashCode) +
        (frekuensiRadio == null ? 0 : frekuensiRadio.hashCode) +
        (lingkup == null ? 0 : lingkup.hashCode) +
        luarDaerah.hashCode +
        isPoskoTerluar.hashCode +
        bolehPerempuan.hashCode +
        (kecamatanId == null ? 0 : kecamatanId.hashCode) +
        (desaId == null ? 0 : desaId.hashCode) +
        (keterangan == null ? 0 : keterangan.hashCode) +
        aktif.hashCode;

  factory Subposko.fromJson(Map<String, dynamic> json) => _$SubposkoFromJson(json);

  Map<String, dynamic> toJson() => _$SubposkoToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

