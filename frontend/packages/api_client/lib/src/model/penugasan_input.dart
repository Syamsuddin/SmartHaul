//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'penugasan_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PenugasanInput {
  /// Returns a new [PenugasanInput] instance.
  PenugasanInput({

    required  this.relawanId,

     this.haulId,

     this.poskoId,

     this.subposkoId,

     this.peranLapangan,

     this.tugas,

     this.shiftMulai,

     this.shiftSelesai,

     this.tanggalMulai,

     this.tanggalSelesai,

     this.status,
  });

  @JsonKey(
    
    name: r'relawan_id',
    required: true,
    includeIfNull: false,
  )


  final String relawanId;



  @JsonKey(
    
    name: r'haul_id',
    required: false,
    includeIfNull: false,
  )


  final String? haulId;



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
    required: false,
    includeIfNull: false,
  )


  final PenugasanInputStatusEnum? status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PenugasanInput &&
      other.relawanId == relawanId &&
      other.haulId == haulId &&
      other.poskoId == poskoId &&
      other.subposkoId == subposkoId &&
      other.peranLapangan == peranLapangan &&
      other.tugas == tugas &&
      other.shiftMulai == shiftMulai &&
      other.shiftSelesai == shiftSelesai &&
      other.tanggalMulai == tanggalMulai &&
      other.tanggalSelesai == tanggalSelesai &&
      other.status == status;

    @override
    int get hashCode =>
        relawanId.hashCode +
        haulId.hashCode +
        poskoId.hashCode +
        subposkoId.hashCode +
        peranLapangan.hashCode +
        tugas.hashCode +
        shiftMulai.hashCode +
        shiftSelesai.hashCode +
        tanggalMulai.hashCode +
        tanggalSelesai.hashCode +
        status.hashCode;

  factory PenugasanInput.fromJson(Map<String, dynamic> json) => _$PenugasanInputFromJson(json);

  Map<String, dynamic> toJson() => _$PenugasanInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum PenugasanInputStatusEnum {
@JsonValue(r'aktif')
aktif(r'aktif'),
@JsonValue(r'selesai')
selesai(r'selesai'),
@JsonValue(r'dibatalkan')
dibatalkan(r'dibatalkan');

const PenugasanInputStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


