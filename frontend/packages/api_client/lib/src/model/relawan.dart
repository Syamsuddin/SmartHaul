//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/penugasan.dart';
import 'package:smarthaul_api/src/model/status_keanggotaan.dart';
import 'package:json_annotation/json_annotation.dart';

part 'relawan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Relawan {
  /// Returns a new [Relawan] instance.
  Relawan({

    required  this.id,

    required  this.namaLengkap,

     this.nikTersamar,

     this.nik,

     this.tempatLahir,

     this.tanggalLahir,

     this.jenisKelamin,

     this.golonganDarah,

     this.alamat,

     this.hp,

     this.pekerjaan,

     this.kecamatanId,

     this.desaId,

     this.divisi,

     this.keahlian,

     this.organisasiId,

     this.penggunaId,

     this.adaPasFoto,

     this.adaFotoKtp,

    required  this.statusKeanggotaan,

     this.penugasanAktif,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'nama_lengkap',
    required: true,
    includeIfNull: false,
  )


  final String namaLengkap;



      /// 4 digit terakhir, mis. ****1234
  @JsonKey(
    
    name: r'nik_tersamar',
    required: false,
    includeIfNull: false,
  )


  final String? nikTersamar;



      /// hanya admin/koord lingkup; didekripsi saat dikirim
  @JsonKey(
    
    name: r'nik',
    required: false,
    includeIfNull: false,
  )


  final String? nik;



  @JsonKey(
    
    name: r'tempat_lahir',
    required: false,
    includeIfNull: false,
  )


  final String? tempatLahir;



  @JsonKey(
    
    name: r'tanggal_lahir',
    required: false,
    includeIfNull: false,
  )


  final DateTime? tanggalLahir;



  @JsonKey(
    
    name: r'jenis_kelamin',
    required: false,
    includeIfNull: false,
  )


  final RelawanJenisKelaminEnum? jenisKelamin;



  @JsonKey(
    
    name: r'golongan_darah',
    required: false,
    includeIfNull: false,
  )


  final RelawanGolonganDarahEnum? golonganDarah;



  @JsonKey(
    
    name: r'alamat',
    required: false,
    includeIfNull: false,
  )


  final String? alamat;



  @JsonKey(
    
    name: r'hp',
    required: false,
    includeIfNull: false,
  )


  final String? hp;



  @JsonKey(
    
    name: r'pekerjaan',
    required: false,
    includeIfNull: false,
  )


  final String? pekerjaan;



  @JsonKey(
    
    name: r'kecamatan_id',
    required: false,
    includeIfNull: false,
  )


  final String? kecamatanId;



  @JsonKey(
    
    name: r'desa_id',
    required: false,
    includeIfNull: false,
  )


  final String? desaId;



  @JsonKey(
    
    name: r'divisi',
    required: false,
    includeIfNull: false,
  )


  final String? divisi;



  @JsonKey(
    
    name: r'keahlian',
    required: false,
    includeIfNull: false,
  )


  final List<String>? keahlian;



  @JsonKey(
    
    name: r'organisasi_id',
    required: false,
    includeIfNull: false,
  )


  final String? organisasiId;



  @JsonKey(
    
    name: r'pengguna_id',
    required: false,
    includeIfNull: false,
  )


  final String? penggunaId;



  @JsonKey(
    
    name: r'ada_pas_foto',
    required: false,
    includeIfNull: false,
  )


  final bool? adaPasFoto;



  @JsonKey(
    
    name: r'ada_foto_ktp',
    required: false,
    includeIfNull: false,
  )


  final bool? adaFotoKtp;



  @JsonKey(
    
    name: r'status_keanggotaan',
    required: true,
    includeIfNull: false,
  )


  final StatusKeanggotaan statusKeanggotaan;



  @JsonKey(
    
    name: r'penugasan_aktif',
    required: false,
    includeIfNull: false,
  )


  final Penugasan? penugasanAktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Relawan &&
      other.id == id &&
      other.namaLengkap == namaLengkap &&
      other.nikTersamar == nikTersamar &&
      other.nik == nik &&
      other.tempatLahir == tempatLahir &&
      other.tanggalLahir == tanggalLahir &&
      other.jenisKelamin == jenisKelamin &&
      other.golonganDarah == golonganDarah &&
      other.alamat == alamat &&
      other.hp == hp &&
      other.pekerjaan == pekerjaan &&
      other.kecamatanId == kecamatanId &&
      other.desaId == desaId &&
      other.divisi == divisi &&
      other.keahlian == keahlian &&
      other.organisasiId == organisasiId &&
      other.penggunaId == penggunaId &&
      other.adaPasFoto == adaPasFoto &&
      other.adaFotoKtp == adaFotoKtp &&
      other.statusKeanggotaan == statusKeanggotaan &&
      other.penugasanAktif == penugasanAktif;

    @override
    int get hashCode =>
        id.hashCode +
        namaLengkap.hashCode +
        nikTersamar.hashCode +
        nik.hashCode +
        (tempatLahir == null ? 0 : tempatLahir.hashCode) +
        (tanggalLahir == null ? 0 : tanggalLahir.hashCode) +
        (jenisKelamin == null ? 0 : jenisKelamin.hashCode) +
        (golonganDarah == null ? 0 : golonganDarah.hashCode) +
        (alamat == null ? 0 : alamat.hashCode) +
        (hp == null ? 0 : hp.hashCode) +
        (pekerjaan == null ? 0 : pekerjaan.hashCode) +
        (kecamatanId == null ? 0 : kecamatanId.hashCode) +
        (desaId == null ? 0 : desaId.hashCode) +
        (divisi == null ? 0 : divisi.hashCode) +
        keahlian.hashCode +
        (organisasiId == null ? 0 : organisasiId.hashCode) +
        (penggunaId == null ? 0 : penggunaId.hashCode) +
        adaPasFoto.hashCode +
        adaFotoKtp.hashCode +
        statusKeanggotaan.hashCode +
        (penugasanAktif == null ? 0 : penugasanAktif.hashCode);

  factory Relawan.fromJson(Map<String, dynamic> json) => _$RelawanFromJson(json);

  Map<String, dynamic> toJson() => _$RelawanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum RelawanJenisKelaminEnum {
@JsonValue(r'L')
L(r'L'),
@JsonValue(r'P')
P(r'P');

const RelawanJenisKelaminEnum(this.value);

final String value;

@override
String toString() => value;
}



enum RelawanGolonganDarahEnum {
@JsonValue(r'A')
A(r'A'),
@JsonValue(r'B')
B(r'B'),
@JsonValue(r'AB')
AB(r'AB'),
@JsonValue(r'O')
O(r'O'),
@JsonValue(r'-')
underscore(r'-');

const RelawanGolonganDarahEnum(this.value);

final String value;

@override
String toString() => value;
}


