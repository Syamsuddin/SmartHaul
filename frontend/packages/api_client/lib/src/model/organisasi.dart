//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'organisasi.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Organisasi {
  /// Returns a new [Organisasi] instance.
  Organisasi({

    required  this.id,

    required  this.nama,

    required  this.jenis,

     this.kontakHp,

    required  this.aktif,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'nama',
    required: true,
    includeIfNull: false,
  )


  final String nama;



  @JsonKey(
    
    name: r'jenis',
    required: true,
    includeIfNull: false,
  )


  final OrganisasiJenisEnum jenis;



  @JsonKey(
    
    name: r'kontak_hp',
    required: false,
    includeIfNull: false,
  )


  final String? kontakHp;



  @JsonKey(
    
    name: r'aktif',
    required: true,
    includeIfNull: false,
  )


  final bool aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Organisasi &&
      other.id == id &&
      other.nama == nama &&
      other.jenis == jenis &&
      other.kontakHp == kontakHp &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        id.hashCode +
        nama.hashCode +
        jenis.hashCode +
        (kontakHp == null ? 0 : kontakHp.hashCode) +
        aktif.hashCode;

  factory Organisasi.fromJson(Map<String, dynamic> json) => _$OrganisasiFromJson(json);

  Map<String, dynamic> toJson() => _$OrganisasiToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum OrganisasiJenisEnum {
@JsonValue(r'mitra')
mitra(r'mitra'),
@JsonValue(r'kontingen')
kontingen(r'kontingen');

const OrganisasiJenisEnum(this.value);

final String value;

@override
String toString() => value;
}


