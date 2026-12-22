//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'barang.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Barang {
  /// Returns a new [Barang] instance.
  Barang({

    required  this.id,

     this.haulId,

     this.organisasiId,

    required  this.nama,

     this.kategori,

    required  this.satuan,

     this.kebutuhan,

     this.ambangMin,

    required  this.stok,

     this.diBawahAmbang,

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



      /// turunan dari mutasi
  @JsonKey(
    
    name: r'stok',
    required: true,
    includeIfNull: false,
  )


  final num stok;



  @JsonKey(
    
    name: r'di_bawah_ambang',
    required: false,
    includeIfNull: false,
  )


  final bool? diBawahAmbang;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Barang &&
      other.id == id &&
      other.haulId == haulId &&
      other.organisasiId == organisasiId &&
      other.nama == nama &&
      other.kategori == kategori &&
      other.satuan == satuan &&
      other.kebutuhan == kebutuhan &&
      other.ambangMin == ambangMin &&
      other.stok == stok &&
      other.diBawahAmbang == diBawahAmbang &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        (organisasiId == null ? 0 : organisasiId.hashCode) +
        nama.hashCode +
        (kategori == null ? 0 : kategori.hashCode) +
        satuan.hashCode +
        (kebutuhan == null ? 0 : kebutuhan.hashCode) +
        (ambangMin == null ? 0 : ambangMin.hashCode) +
        stok.hashCode +
        diBawahAmbang.hashCode +
        aktif.hashCode;

  factory Barang.fromJson(Map<String, dynamic> json) => _$BarangFromJson(json);

  Map<String, dynamic> toJson() => _$BarangToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

