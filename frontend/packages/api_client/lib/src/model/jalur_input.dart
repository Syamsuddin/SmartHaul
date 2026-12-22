//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/line_string.dart';
import 'package:json_annotation/json_annotation.dart';

part 'jalur_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class JalurInput {
  /// Returns a new [JalurInput] instance.
  JalurInput({

    required  this.kode,

    required  this.nama,

    required  this.pAwalId,

    required  this.pAkhirId,

    required  this.geom,

     this.panjangM,

     this.lajur,

     this.aktif,
  });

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
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is JalurInput &&
      other.kode == kode &&
      other.nama == nama &&
      other.pAwalId == pAwalId &&
      other.pAkhirId == pAkhirId &&
      other.geom == geom &&
      other.panjangM == panjangM &&
      other.lajur == lajur &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        kode.hashCode +
        nama.hashCode +
        pAwalId.hashCode +
        pAkhirId.hashCode +
        geom.hashCode +
        panjangM.hashCode +
        lajur.hashCode +
        aktif.hashCode;

  factory JalurInput.fromJson(Map<String, dynamic> json) => _$JalurInputFromJson(json);

  Map<String, dynamic> toJson() => _$JalurInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

