//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'persimpangan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Persimpangan {
  /// Returns a new [Persimpangan] instance.
  Persimpangan({

    required  this.id,

    required  this.kode,

    required  this.nama,

    required  this.geom,

     this.gerbangWilayah,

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
    
    name: r'geom',
    required: true,
    includeIfNull: false,
  )


  final Point geom;



  @JsonKey(
    
    name: r'gerbang_wilayah',
    required: false,
    includeIfNull: false,
  )


  final bool? gerbangWilayah;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Persimpangan &&
      other.id == id &&
      other.kode == kode &&
      other.nama == nama &&
      other.geom == geom &&
      other.gerbangWilayah == gerbangWilayah &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        id.hashCode +
        kode.hashCode +
        nama.hashCode +
        geom.hashCode +
        gerbangWilayah.hashCode +
        aktif.hashCode;

  factory Persimpangan.fromJson(Map<String, dynamic> json) => _$PersimpanganFromJson(json);

  Map<String, dynamic> toJson() => _$PersimpanganToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

