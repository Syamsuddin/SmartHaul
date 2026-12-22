//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'rekap_baris_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RekapBarisInner {
  /// Returns a new [RekapBarisInner] instance.
  RekapBarisInner({

     this.kunci,

     this.label,

     this.relawanAktif,

     this.relawanCalon,

     this.posko,

     this.subposko,

     this.penugasanAktif,

     this.checkin,

     this.laporanSelesai,

     this.barangDiBawahAmbang,

     this.porsiSalur,
  });

  @JsonKey(
    
    name: r'kunci',
    required: false,
    includeIfNull: false,
  )


  final String? kunci;



  @JsonKey(
    
    name: r'label',
    required: false,
    includeIfNull: false,
  )


  final String? label;



  @JsonKey(
    
    name: r'relawan_aktif',
    required: false,
    includeIfNull: false,
  )


  final int? relawanAktif;



  @JsonKey(
    
    name: r'relawan_calon',
    required: false,
    includeIfNull: false,
  )


  final int? relawanCalon;



  @JsonKey(
    
    name: r'posko',
    required: false,
    includeIfNull: false,
  )


  final int? posko;



  @JsonKey(
    
    name: r'subposko',
    required: false,
    includeIfNull: false,
  )


  final int? subposko;



  @JsonKey(
    
    name: r'penugasan_aktif',
    required: false,
    includeIfNull: false,
  )


  final int? penugasanAktif;



  @JsonKey(
    
    name: r'checkin',
    required: false,
    includeIfNull: false,
  )


  final int? checkin;



  @JsonKey(
    
    name: r'laporan_selesai',
    required: false,
    includeIfNull: false,
  )


  final int? laporanSelesai;



  @JsonKey(
    
    name: r'barang_di_bawah_ambang',
    required: false,
    includeIfNull: false,
  )


  final int? barangDiBawahAmbang;



  @JsonKey(
    
    name: r'porsi_salur',
    required: false,
    includeIfNull: false,
  )


  final int? porsiSalur;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RekapBarisInner &&
      other.kunci == kunci &&
      other.label == label &&
      other.relawanAktif == relawanAktif &&
      other.relawanCalon == relawanCalon &&
      other.posko == posko &&
      other.subposko == subposko &&
      other.penugasanAktif == penugasanAktif &&
      other.checkin == checkin &&
      other.laporanSelesai == laporanSelesai &&
      other.barangDiBawahAmbang == barangDiBawahAmbang &&
      other.porsiSalur == porsiSalur;

    @override
    int get hashCode =>
        kunci.hashCode +
        label.hashCode +
        relawanAktif.hashCode +
        relawanCalon.hashCode +
        posko.hashCode +
        subposko.hashCode +
        penugasanAktif.hashCode +
        checkin.hashCode +
        laporanSelesai.hashCode +
        barangDiBawahAmbang.hashCode +
        porsiSalur.hashCode;

  factory RekapBarisInner.fromJson(Map<String, dynamic> json) => _$RekapBarisInnerFromJson(json);

  Map<String, dynamic> toJson() => _$RekapBarisInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

