//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'pengumuman_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PengumumanInput {
  /// Returns a new [PengumumanInput] instance.
  PengumumanInput({

    required  this.judul,

    required  this.isi,

    required  this.sasaran,

     this.sasaranId,
  });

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


  final PengumumanInputSasaranEnum sasaran;



  @JsonKey(
    
    name: r'sasaran_id',
    required: false,
    includeIfNull: false,
  )


  final String? sasaranId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PengumumanInput &&
      other.judul == judul &&
      other.isi == isi &&
      other.sasaran == sasaran &&
      other.sasaranId == sasaranId;

    @override
    int get hashCode =>
        judul.hashCode +
        isi.hashCode +
        sasaran.hashCode +
        sasaranId.hashCode;

  factory PengumumanInput.fromJson(Map<String, dynamic> json) => _$PengumumanInputFromJson(json);

  Map<String, dynamic> toJson() => _$PengumumanInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum PengumumanInputSasaranEnum {
@JsonValue(r'publik')
publik(r'publik'),
@JsonValue(r'semua_petugas')
semuaPetugas(r'semua_petugas'),
@JsonValue(r'zona_koordinasi')
zonaKoordinasi(r'zona_koordinasi'),
@JsonValue(r'organisasi')
organisasi(r'organisasi');

const PengumumanInputSasaranEnum(this.value);

final String value;

@override
String toString() => value;
}


