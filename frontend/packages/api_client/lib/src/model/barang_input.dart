//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'barang_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BarangInput {
  /// Returns a new [BarangInput] instance.
  BarangInput({

     this.haulId,

     this.organisasiId,

    required  this.nama,

     this.kategori,

    required  this.satuan,

     this.kebutuhan,

     this.ambangMin,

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
    
    name: r'kategori',
    required: false,
    includeIfNull: false,
  )


  final String? kategori;



  @JsonKey(
    
    name: r'satuan',
    required: true,
    includeIfNull: false,
  )


  final String satuan;



  @JsonKey(
    
    name: r'kebutuhan',
    required: false,
    includeIfNull: false,
  )


  final num? kebutuhan;



  @JsonKey(
    
    name: r'ambang_min',
    required: false,
    includeIfNull: false,
  )


  final num? ambangMin;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BarangInput &&
      other.haulId == haulId &&
      other.organisasiId == organisasiId &&
      other.nama == nama &&
      other.kategori == kategori &&
      other.satuan == satuan &&
      other.kebutuhan == kebutuhan &&
      other.ambangMin == ambangMin &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        haulId.hashCode +
        organisasiId.hashCode +
        nama.hashCode +
        kategori.hashCode +
        satuan.hashCode +
        kebutuhan.hashCode +
        ambangMin.hashCode +
        aktif.hashCode;

  factory BarangInput.fromJson(Map<String, dynamic> json) => _$BarangInputFromJson(json);

  Map<String, dynamic> toJson() => _$BarangInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

