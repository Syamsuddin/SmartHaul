//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'dapur_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DapurInput {
  /// Returns a new [DapurInput] instance.
  DapurInput({

     this.haulId,

     this.organisasiId,

    required  this.nama,

     this.geom,

    required  this.kapasitasPorsi,

     this.jamBuka,

     this.aktif,
  });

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
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DapurInput &&
      other.haulId == haulId &&
      other.organisasiId == organisasiId &&
      other.nama == nama &&
      other.geom == geom &&
      other.kapasitasPorsi == kapasitasPorsi &&
      other.jamBuka == jamBuka &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        haulId.hashCode +
        organisasiId.hashCode +
        nama.hashCode +
        geom.hashCode +
        kapasitasPorsi.hashCode +
        jamBuka.hashCode +
        aktif.hashCode;

  factory DapurInput.fromJson(Map<String, dynamic> json) => _$DapurInputFromJson(json);

  Map<String, dynamic> toJson() => _$DapurInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

