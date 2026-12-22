//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'relawan_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RelawanInput {
  /// Returns a new [RelawanInput] instance.
  RelawanInput({

    required  this.namaLengkap,

    required  this.nik,

     this.tempatLahir,

     this.tanggalLahir,

     this.jenisKelamin,

     this.golonganDarah,

     this.alamat,

    required  this.hp,

     this.pekerjaan,

     this.kecamatanId,

     this.desaId,

     this.divisi,

     this.keahlian,

     this.organisasiId,

     this.pasFotoBase64,

     this.fotoKtpBase64,

    required  this.persetujuan,
  });

  @JsonKey(
    
    name: r'nama_lengkap',
    required: true,
    includeIfNull: false,
  )


  final String namaLengkap;



  @JsonKey(
    
    name: r'nik',
    required: true,
    includeIfNull: false,
  )


  final String nik;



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


  final RelawanInputJenisKelaminEnum? jenisKelamin;



  @JsonKey(
    
    name: r'golongan_darah',
    required: false,
    includeIfNull: false,
  )


  final RelawanInputGolonganDarahEnum? golonganDarah;



  @JsonKey(
    
    name: r'alamat',
    required: false,
    includeIfNull: false,
  )


  final String? alamat;



  @JsonKey(
    
    name: r'hp',
    required: true,
    includeIfNull: false,
  )


  final String hp;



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



      /// JPEG ≤ 1 MB
  @JsonKey(
    
    name: r'pas_foto_base64',
    required: false,
    includeIfNull: false,
  )


  final String? pasFotoBase64;



      /// JPEG ≤ 2 MB
  @JsonKey(
    
    name: r'foto_ktp_base64',
    required: false,
    includeIfNull: false,
  )


  final String? fotoKtpBase64;



      /// persetujuan pemrosesan data pribadi
  @JsonKey(
    
    name: r'persetujuan',
    required: true,
    includeIfNull: false,
  )


  final bool persetujuan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RelawanInput &&
      other.namaLengkap == namaLengkap &&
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
      other.pasFotoBase64 == pasFotoBase64 &&
      other.fotoKtpBase64 == fotoKtpBase64 &&
      other.persetujuan == persetujuan;

    @override
    int get hashCode =>
        namaLengkap.hashCode +
        nik.hashCode +
        tempatLahir.hashCode +
        tanggalLahir.hashCode +
        jenisKelamin.hashCode +
        golonganDarah.hashCode +
        alamat.hashCode +
        hp.hashCode +
        pekerjaan.hashCode +
        kecamatanId.hashCode +
        desaId.hashCode +
        divisi.hashCode +
        keahlian.hashCode +
        organisasiId.hashCode +
        pasFotoBase64.hashCode +
        fotoKtpBase64.hashCode +
        persetujuan.hashCode;

  factory RelawanInput.fromJson(Map<String, dynamic> json) => _$RelawanInputFromJson(json);

  Map<String, dynamic> toJson() => _$RelawanInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum RelawanInputJenisKelaminEnum {
@JsonValue(r'L')
L(r'L'),
@JsonValue(r'P')
P(r'P');

const RelawanInputJenisKelaminEnum(this.value);

final String value;

@override
String toString() => value;
}



enum RelawanInputGolonganDarahEnum {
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

const RelawanInputGolonganDarahEnum(this.value);

final String value;

@override
String toString() => value;
}


