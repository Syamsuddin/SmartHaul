//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'penugasan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Penugasan {
  /// Returns a new [Penugasan] instance.
  Penugasan({

    required  this.id,

    required  this.relawanId,

     this.relawanNama,

    required  this.haulId,

     this.poskoId,

     this.subposkoId,

     this.lokasiNama,

     this.peranLapangan,

     this.tugas,

     this.shiftMulai,

     this.shiftSelesai,

     this.tanggalMulai,

     this.tanggalSelesai,

    required  this.status,

     this.checkinAt,

     this.laporanId,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'relawan_id',
    required: true,
    includeIfNull: false,
  )


  final String relawanId;



  @JsonKey(
    
    name: r'relawan_nama',
    required: false,
    includeIfNull: false,
  )


  final String? relawanNama;



  @JsonKey(
    
    name: r'haul_id',
    required: true,
    includeIfNull: false,
  )


  final String haulId;



  @JsonKey(
    
    name: r'posko_id',
    required: false,
    includeIfNull: false,
  )


  final String? poskoId;



  @JsonKey(
    
    name: r'subposko_id',
    required: false,
    includeIfNull: false,
  )


  final String? subposkoId;



  @JsonKey(
    
    name: r'lokasi_nama',
    required: false,
    includeIfNull: false,
  )


  final String? lokasiNama;



  @JsonKey(
    
    name: r'peran_lapangan',
    required: false,
    includeIfNull: false,
  )


  final String? peranLapangan;



  @JsonKey(
    
    name: r'tugas',
    required: false,
    includeIfNull: false,
  )


  final String? tugas;



  @JsonKey(
    
    name: r'shift_mulai',
    required: false,
    includeIfNull: false,
  )


  final DateTime? shiftMulai;



  @JsonKey(
    
    name: r'shift_selesai',
    required: false,
    includeIfNull: false,
  )


  final DateTime? shiftSelesai;



  @JsonKey(
    
    name: r'tanggal_mulai',
    required: false,
    includeIfNull: false,
  )


  final DateTime? tanggalMulai;



  @JsonKey(
    
    name: r'tanggal_selesai',
    required: false,
    includeIfNull: false,
  )


  final DateTime? tanggalSelesai;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final PenugasanStatusEnum status;



  @JsonKey(
    
    name: r'checkin_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? checkinAt;



  @JsonKey(
    
    name: r'laporan_id',
    required: false,
    includeIfNull: false,
  )


  final String? laporanId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Penugasan &&
      other.id == id &&
      other.relawanId == relawanId &&
      other.relawanNama == relawanNama &&
      other.haulId == haulId &&
      other.poskoId == poskoId &&
      other.subposkoId == subposkoId &&
      other.lokasiNama == lokasiNama &&
      other.peranLapangan == peranLapangan &&
      other.tugas == tugas &&
      other.shiftMulai == shiftMulai &&
      other.shiftSelesai == shiftSelesai &&
      other.tanggalMulai == tanggalMulai &&
      other.tanggalSelesai == tanggalSelesai &&
      other.status == status &&
      other.checkinAt == checkinAt &&
      other.laporanId == laporanId;

    @override
    int get hashCode =>
        id.hashCode +
        relawanId.hashCode +
        relawanNama.hashCode +
        haulId.hashCode +
        (poskoId == null ? 0 : poskoId.hashCode) +
        (subposkoId == null ? 0 : subposkoId.hashCode) +
        lokasiNama.hashCode +
        (peranLapangan == null ? 0 : peranLapangan.hashCode) +
        (tugas == null ? 0 : tugas.hashCode) +
        (shiftMulai == null ? 0 : shiftMulai.hashCode) +
        (shiftSelesai == null ? 0 : shiftSelesai.hashCode) +
        (tanggalMulai == null ? 0 : tanggalMulai.hashCode) +
        (tanggalSelesai == null ? 0 : tanggalSelesai.hashCode) +
        status.hashCode +
        (checkinAt == null ? 0 : checkinAt.hashCode) +
        (laporanId == null ? 0 : laporanId.hashCode);

  factory Penugasan.fromJson(Map<String, dynamic> json) => _$PenugasanFromJson(json);

  Map<String, dynamic> toJson() => _$PenugasanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum PenugasanStatusEnum {
@JsonValue(r'aktif')
aktif(r'aktif'),
@JsonValue(r'selesai')
selesai(r'selesai'),
@JsonValue(r'dibatalkan')
dibatalkan(r'dibatalkan');

const PenugasanStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


