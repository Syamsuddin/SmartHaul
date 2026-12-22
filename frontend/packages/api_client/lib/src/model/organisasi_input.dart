//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'organisasi_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class OrganisasiInput {
  /// Returns a new [OrganisasiInput] instance.
  OrganisasiInput({

    required  this.nama,

    required  this.jenis,

     this.kontakHp,

     this.aktif,
  });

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


  final OrganisasiInputJenisEnum jenis;



  @JsonKey(
    
    name: r'kontak_hp',
    required: false,
    includeIfNull: false,
  )


  final String? kontakHp;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is OrganisasiInput &&
      other.nama == nama &&
      other.jenis == jenis &&
      other.kontakHp == kontakHp &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        nama.hashCode +
        jenis.hashCode +
        kontakHp.hashCode +
        aktif.hashCode;

  factory OrganisasiInput.fromJson(Map<String, dynamic> json) => _$OrganisasiInputFromJson(json);

  Map<String, dynamic> toJson() => _$OrganisasiInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum OrganisasiInputJenisEnum {
@JsonValue(r'mitra')
mitra(r'mitra'),
@JsonValue(r'kontingen')
kontingen(r'kontingen');

const OrganisasiInputJenisEnum(this.value);

final String value;

@override
String toString() => value;
}


