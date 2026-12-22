//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'pengumuman.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Pengumuman {
  /// Returns a new [Pengumuman] instance.
  Pengumuman({

    required  this.id,

    required  this.judul,

    required  this.isi,

    required  this.sasaran,

     this.sasaranId,

    required  this.status,

     this.terbitAt,

     this.penggunaId,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'judul',
    required: true,
    includeIfNull: false,
  )


  final String judul;



  @JsonKey(
    
    name: r'isi',
    required: true,
    includeIfNull: false,
  )


  final String isi;



  @JsonKey(
    
    name: r'sasaran',
    required: true,
    includeIfNull: false,
  )


  final PengumumanSasaranEnum sasaran;



  @JsonKey(
    
    name: r'sasaran_id',
    required: false,
    includeIfNull: false,
  )


  final String? sasaranId;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final PengumumanStatusEnum status;



  @JsonKey(
    
    name: r'terbit_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? terbitAt;



  @JsonKey(
    
    name: r'pengguna_id',
    required: false,
    includeIfNull: false,
  )


  final String? penggunaId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Pengumuman &&
      other.id == id &&
      other.judul == judul &&
      other.isi == isi &&
      other.sasaran == sasaran &&
      other.sasaranId == sasaranId &&
      other.status == status &&
      other.terbitAt == terbitAt &&
      other.penggunaId == penggunaId;

    @override
    int get hashCode =>
        id.hashCode +
        judul.hashCode +
        isi.hashCode +
        sasaran.hashCode +
        (sasaranId == null ? 0 : sasaranId.hashCode) +
        status.hashCode +
        (terbitAt == null ? 0 : terbitAt.hashCode) +
        penggunaId.hashCode;

  factory Pengumuman.fromJson(Map<String, dynamic> json) => _$PengumumanFromJson(json);

  Map<String, dynamic> toJson() => _$PengumumanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum PengumumanSasaranEnum {
@JsonValue(r'publik')
publik(r'publik'),
@JsonValue(r'semua_petugas')
semuaPetugas(r'semua_petugas'),
@JsonValue(r'zona_koordinasi')
zonaKoordinasi(r'zona_koordinasi'),
@JsonValue(r'organisasi')
organisasi(r'organisasi');

const PengumumanSasaranEnum(this.value);

final String value;

@override
String toString() => value;
}



enum PengumumanStatusEnum {
@JsonValue(r'draf')
draf(r'draf'),
@JsonValue(r'terbit')
terbit(r'terbit'),
@JsonValue(r'dicabut')
dicabut(r'dicabut');

const PengumumanStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


