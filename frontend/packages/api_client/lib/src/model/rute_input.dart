//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/fase.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rute_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RuteInput {
  /// Returns a new [RuteInput] instance.
  RuteInput({

    required  this.haulId,

    required  this.kode,

    required  this.nama,

    required  this.fase,

    required  this.zonaStikerId,

     this.dasarResmi,

     this.berlakuMulai,

     this.berlakuSelesai,

     this.kpTujuan,
  });

  @JsonKey(
    
    name: r'haul_id',
    required: true,
    includeIfNull: false,
  )


  final String haulId;



  @JsonKey(
    
    name: r'kode',
    required: true,
    includeIfNull: false,
  )


  final String kode;



  @JsonKey(
    
    name: r'nama',
    required: true,
    includeIfNull: false,
  )


  final String nama;



  @JsonKey(
    
    name: r'fase',
    required: true,
    includeIfNull: false,
  )


  final Fase fase;



  @JsonKey(
    
    name: r'zona_stiker_id',
    required: true,
    includeIfNull: false,
  )


  final String zonaStikerId;



  @JsonKey(
    
    name: r'dasar_resmi',
    required: false,
    includeIfNull: false,
  )


  final String? dasarResmi;



  @JsonKey(
    
    name: r'berlaku_mulai',
    required: false,
    includeIfNull: false,
  )


  final DateTime? berlakuMulai;



  @JsonKey(
    
    name: r'berlaku_selesai',
    required: false,
    includeIfNull: false,
  )


  final DateTime? berlakuSelesai;



  @JsonKey(
    
    name: r'kp_tujuan',
    required: false,
    includeIfNull: false,
  )


  final List<String>? kpTujuan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RuteInput &&
      other.haulId == haulId &&
      other.kode == kode &&
      other.nama == nama &&
      other.fase == fase &&
      other.zonaStikerId == zonaStikerId &&
      other.dasarResmi == dasarResmi &&
      other.berlakuMulai == berlakuMulai &&
      other.berlakuSelesai == berlakuSelesai &&
      other.kpTujuan == kpTujuan;

    @override
    int get hashCode =>
        haulId.hashCode +
        kode.hashCode +
        nama.hashCode +
        fase.hashCode +
        zonaStikerId.hashCode +
        dasarResmi.hashCode +
        berlakuMulai.hashCode +
        berlakuSelesai.hashCode +
        kpTujuan.hashCode;

  factory RuteInput.fromJson(Map<String, dynamic> json) => _$RuteInputFromJson(json);

  Map<String, dynamic> toJson() => _$RuteInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

