//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'penginapan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Penginapan {
  /// Returns a new [Penginapan] instance.
  Penginapan({

    required  this.id,

     this.haulId,

     this.zonaKoordinasiId,

    required  this.nama,

    required  this.geom,

     this.kapasitas,

     this.kategori,

     this.kontak,

    required  this.status,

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
    required: true,
    includeIfNull: false,
  )


  final PenginapanStatusEnum status;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Penginapan &&
      other.id == id &&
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
        id.hashCode +
        haulId.hashCode +
        (zonaKoordinasiId == null ? 0 : zonaKoordinasiId.hashCode) +
        nama.hashCode +
        geom.hashCode +
        (kapasitas == null ? 0 : kapasitas.hashCode) +
        (kategori == null ? 0 : kategori.hashCode) +
        (kontak == null ? 0 : kontak.hashCode) +
        status.hashCode +
        aktif.hashCode;

  factory Penginapan.fromJson(Map<String, dynamic> json) => _$PenginapanFromJson(json);

  Map<String, dynamic> toJson() => _$PenginapanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum PenginapanStatusEnum {
@JsonValue(r'tersedia')
tersedia(r'tersedia'),
@JsonValue(r'penuh')
penuh(r'penuh'),
@JsonValue(r'tutup')
tutup(r'tutup');

const PenginapanStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


