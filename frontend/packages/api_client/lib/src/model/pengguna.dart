//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/modul.dart';
import 'package:smarthaul_api/src/model/peran.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pengguna.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Pengguna {
  /// Returns a new [Pengguna] instance.
  Pengguna({

    required  this.id,

    required  this.nama,

    required  this.username,

     this.hp,

    required  this.peran,

     this.modul,

     this.organisasiId,

     this.zonaKoordinasiId,

     this.relawanId,

    required  this.aktif,

     this.lastLoginAt,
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



      /// lingkup koordinator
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
    required: true,
    includeIfNull: false,
  )


  final bool aktif;



  @JsonKey(
    
    name: r'last_login_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastLoginAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Pengguna &&
      other.id == id &&
      other.nama == nama &&
      other.username == username &&
      other.hp == hp &&
      other.peran == peran &&
      other.modul == modul &&
      other.organisasiId == organisasiId &&
      other.zonaKoordinasiId == zonaKoordinasiId &&
      other.relawanId == relawanId &&
      other.aktif == aktif &&
      other.lastLoginAt == lastLoginAt;

    @override
    int get hashCode =>
        id.hashCode +
        nama.hashCode +
        username.hashCode +
        (hp == null ? 0 : hp.hashCode) +
        peran.hashCode +
        modul.hashCode +
        (organisasiId == null ? 0 : organisasiId.hashCode) +
        (zonaKoordinasiId == null ? 0 : zonaKoordinasiId.hashCode) +
        (relawanId == null ? 0 : relawanId.hashCode) +
        aktif.hashCode +
        (lastLoginAt == null ? 0 : lastLoginAt.hashCode);

  factory Pengguna.fromJson(Map<String, dynamic> json) => _$PenggunaFromJson(json);

  Map<String, dynamic> toJson() => _$PenggunaToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

