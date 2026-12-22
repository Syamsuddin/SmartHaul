//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'dapur.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Dapur {
  /// Returns a new [Dapur] instance.
  Dapur({

    required  this.id,

     this.haulId,

     this.organisasiId,

    required  this.nama,

     this.geom,

    required  this.kapasitasPorsi,

     this.jamBuka,

     this.porsiMasakHariIni,

     this.porsiSalurHariIni,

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
    required: false,
    includeIfNull: false,
  )


  final Point? geom;



  @JsonKey(
    
    name: r'kapasitas_porsi',
    required: true,
    includeIfNull: false,
  )


  final int kapasitasPorsi;



  @JsonKey(
    
    name: r'jam_buka',
    required: false,
    includeIfNull: false,
  )


  final String? jamBuka;



  @JsonKey(
    
    name: r'porsi_masak_hari_ini',
    required: false,
    includeIfNull: false,
  )


  final int? porsiMasakHariIni;



  @JsonKey(
    
    name: r'porsi_salur_hari_ini',
    required: false,
    includeIfNull: false,
  )


  final int? porsiSalurHariIni;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Dapur &&
      other.id == id &&
      other.haulId == haulId &&
      other.organisasiId == organisasiId &&
      other.nama == nama &&
      other.geom == geom &&
      other.kapasitasPorsi == kapasitasPorsi &&
      other.jamBuka == jamBuka &&
      other.porsiMasakHariIni == porsiMasakHariIni &&
      other.porsiSalurHariIni == porsiSalurHariIni &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        (organisasiId == null ? 0 : organisasiId.hashCode) +
        nama.hashCode +
        (geom == null ? 0 : geom.hashCode) +
        kapasitasPorsi.hashCode +
        (jamBuka == null ? 0 : jamBuka.hashCode) +
        porsiMasakHariIni.hashCode +
        porsiSalurHariIni.hashCode +
        aktif.hashCode;

  factory Dapur.fromJson(Map<String, dynamic> json) => _$DapurFromJson(json);

  Map<String, dynamic> toJson() => _$DapurToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

