//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/modul.dart';
import 'package:smarthaul_api/src/model/peran.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pengguna_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PenggunaInput {
  /// Returns a new [PenggunaInput] instance.
  PenggunaInput({

    required  this.nama,

    required  this.username,

     this.hp,

     this.password,

    required  this.peran,

     this.modul,

     this.organisasiId,

     this.zonaKoordinasiId,

     this.relawanId,

     this.aktif,
  });

  @JsonKey(
    
    name: r'nama',
    required: true,
    includeIfNull: false,
  )


  final String nama;



  @JsonKey(
    
    name: r'username',
    required: true,
    includeIfNull: false,
  )


  final String username;



  @JsonKey(
    
    name: r'hp',
    required: false,
    includeIfNull: false,
  )


  final String? hp;



  @JsonKey(
    
    name: r'password',
    required: false,
    includeIfNull: false,
  )


  final String? password;



  @JsonKey(
    
    name: r'peran',
    required: true,
    includeIfNull: false,
  )


  final Peran peran;



  @JsonKey(
    
    name: r'modul',
    required: false,
    includeIfNull: false,
  )


  final List<Modul>? modul;



  @JsonKey(
    
    name: r'organisasi_id',
    required: false,
    includeIfNull: false,
  )


  final String? organisasiId;



  @JsonKey(
    
    name: r'zona_koordinasi_id',
    required: false,
    includeIfNull: false,
  )


  final String? zonaKoordinasiId;



  @JsonKey(
    
    name: r'relawan_id',
    required: false,
    includeIfNull: false,
  )


  final String? relawanId;



  @JsonKey(
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PenggunaInput &&
      other.nama == nama &&
      other.username == username &&
      other.hp == hp &&
      other.password == password &&
      other.peran == peran &&
      other.modul == modul &&
      other.organisasiId == organisasiId &&
      other.zonaKoordinasiId == zonaKoordinasiId &&
      other.relawanId == relawanId &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        nama.hashCode +
        username.hashCode +
        hp.hashCode +
        password.hashCode +
        peran.hashCode +
        modul.hashCode +
        organisasiId.hashCode +
        zonaKoordinasiId.hashCode +
        relawanId.hashCode +
        aktif.hashCode;

  factory PenggunaInput.fromJson(Map<String, dynamic> json) => _$PenggunaInputFromJson(json);

  Map<String, dynamic> toJson() => _$PenggunaInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

