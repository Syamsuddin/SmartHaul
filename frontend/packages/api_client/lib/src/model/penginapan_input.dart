//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'penginapan_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PenginapanInput {
  /// Returns a new [PenginapanInput] instance.
  PenginapanInput({

     this.haulId,

     this.zonaKoordinasiId,

    required  this.nama,

    required  this.geom,

     this.kapasitas,

     this.kategori,

     this.kontak,

     this.status,

     this.aktif,
  });

  @JsonKey(
    
    name: r'haul_id',
    required: false,
    includeIfNull: false,
  )


  final String? haulId;



  @JsonKey(
    
    name: r'zona_koordinasi_id',
    required: false,
    includeIfNull: false,
  )


  final String? zonaKoordinasiId;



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
    
    name: r'kapasitas',
    required: false,
    includeIfNull: false,
  )


  final int? kapasitas;



  @JsonKey(
    
    name: r'kategori',
    required: false,
    includeIfNull: false,
  )


  final String? kategori;



  @JsonKey(
    
    name: r'kontak',
    required: false,
    includeIfNull: false,
  )


  final String? kontak;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final PenginapanInputStatusEnum? status;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PenginapanInput &&
      other.haulId == haulId &&
      other.zonaKoordinasiId == zonaKoordinasiId &&
      other.nama == nama &&
      other.geom == geom &&
      other.kapasitas == kapasitas &&
      other.kategori == kategori &&
      other.kontak == kontak &&
      other.status == status &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        haulId.hashCode +
        zonaKoordinasiId.hashCode +
        nama.hashCode +
        geom.hashCode +
        kapasitas.hashCode +
        kategori.hashCode +
        kontak.hashCode +
        status.hashCode +
        aktif.hashCode;

  factory PenginapanInput.fromJson(Map<String, dynamic> json) => _$PenginapanInputFromJson(json);

  Map<String, dynamic> toJson() => _$PenginapanInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum PenginapanInputStatusEnum {
@JsonValue(r'tersedia')
tersedia(r'tersedia'),
@JsonValue(r'penuh')
penuh(r'penuh'),
@JsonValue(r'tutup')
tutup(r'tutup');

const PenginapanInputStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


