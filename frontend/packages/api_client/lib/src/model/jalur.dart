//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/kondisi_jalur.dart';
import 'package:smarthaul_api/src/model/line_string.dart';
import 'package:json_annotation/json_annotation.dart';

part 'jalur.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Jalur {
  /// Returns a new [Jalur] instance.
  Jalur({

    required  this.id,

    required  this.kode,

    required  this.nama,

    required  this.pAwalId,

    required  this.pAkhirId,

    required  this.geom,

     this.panjangM,

     this.lajur,

     this.kondisiTerakhir,

     this.aktif,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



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
    
    name: r'p_awal_id',
    required: true,
    includeIfNull: false,
  )


  final String pAwalId;



  @JsonKey(
    
    name: r'p_akhir_id',
    required: true,
    includeIfNull: false,
  )


  final String pAkhirId;



  @JsonKey(
    
    name: r'geom',
    required: true,
    includeIfNull: false,
  )


  final LineString geom;



  @JsonKey(
    
    name: r'panjang_m',
    required: false,
    includeIfNull: false,
  )


  final int? panjangM;



  @JsonKey(
    
    name: r'lajur',
    required: false,
    includeIfNull: false,
  )


  final int? lajur;



  @JsonKey(
    
    name: r'kondisi_terakhir',
    required: false,
    includeIfNull: false,
  )


  final KondisiJalur? kondisiTerakhir;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Jalur &&
      other.id == id &&
      other.kode == kode &&
      other.nama == nama &&
      other.pAwalId == pAwalId &&
      other.pAkhirId == pAkhirId &&
      other.geom == geom &&
      other.panjangM == panjangM &&
      other.lajur == lajur &&
      other.kondisiTerakhir == kondisiTerakhir &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        id.hashCode +
        kode.hashCode +
        nama.hashCode +
        pAwalId.hashCode +
        pAkhirId.hashCode +
        geom.hashCode +
        (panjangM == null ? 0 : panjangM.hashCode) +
        (lajur == null ? 0 : lajur.hashCode) +
        (kondisiTerakhir == null ? 0 : kondisiTerakhir.hashCode) +
        aktif.hashCode;

  factory Jalur.fromJson(Map<String, dynamic> json) => _$JalurFromJson(json);

  Map<String, dynamic> toJson() => _$JalurToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

