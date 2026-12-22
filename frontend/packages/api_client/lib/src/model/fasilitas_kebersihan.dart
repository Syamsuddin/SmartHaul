//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:smarthaul_api/src/model/jenis_fasilitas.dart';
import 'package:smarthaul_api/src/model/kondisi_fasilitas.dart';
import 'package:json_annotation/json_annotation.dart';

part 'fasilitas_kebersihan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FasilitasKebersihan {
  /// Returns a new [FasilitasKebersihan] instance.
  FasilitasKebersihan({

    required  this.id,

     this.haulId,

    required  this.jenis,

    required  this.nama,

    required  this.geom,

    required  this.kondisi,

     this.diperbaruiAt,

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
    
    name: r'jenis',
    required: true,
    includeIfNull: false,
  )


  final JenisFasilitas jenis;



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
    
    name: r'kondisi',
    required: true,
    includeIfNull: false,
  )


  final KondisiFasilitas kondisi;



  @JsonKey(
    
    name: r'diperbarui_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? diperbaruiAt;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is FasilitasKebersihan &&
      other.id == id &&
      other.haulId == haulId &&
      other.jenis == jenis &&
      other.nama == nama &&
      other.geom == geom &&
      other.kondisi == kondisi &&
      other.diperbaruiAt == diperbaruiAt &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        jenis.hashCode +
        nama.hashCode +
        geom.hashCode +
        kondisi.hashCode +
        diperbaruiAt.hashCode +
        aktif.hashCode;

  factory FasilitasKebersihan.fromJson(Map<String, dynamic> json) => _$FasilitasKebersihanFromJson(json);

  Map<String, dynamic> toJson() => _$FasilitasKebersihanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

