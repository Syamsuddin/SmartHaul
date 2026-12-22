//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/fase.dart';
import 'package:smarthaul_api/src/model/rute_jalur_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rute.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Rute {
  /// Returns a new [Rute] instance.
  Rute({

    required  this.id,

    required  this.haulId,

    required  this.kode,

    required  this.nama,

    required  this.fase,

    required  this.zonaStikerId,

     this.dasarResmi,

     this.berlakuMulai,

     this.berlakuSelesai,

     this.jalur,

     this.kpTujuan,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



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
    
    name: r'jalur',
    required: false,
    includeIfNull: false,
  )


  final List<RuteJalurInner>? jalur;



  @JsonKey(
    
    name: r'kp_tujuan',
    required: false,
    includeIfNull: false,
  )


  final List<String>? kpTujuan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Rute &&
      other.id == id &&
      other.haulId == haulId &&
      other.kode == kode &&
      other.nama == nama &&
      other.fase == fase &&
      other.zonaStikerId == zonaStikerId &&
      other.dasarResmi == dasarResmi &&
      other.berlakuMulai == berlakuMulai &&
      other.berlakuSelesai == berlakuSelesai &&
      other.jalur == jalur &&
      other.kpTujuan == kpTujuan;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        kode.hashCode +
        nama.hashCode +
        fase.hashCode +
        zonaStikerId.hashCode +
        (dasarResmi == null ? 0 : dasarResmi.hashCode) +
        (berlakuMulai == null ? 0 : berlakuMulai.hashCode) +
        (berlakuSelesai == null ? 0 : berlakuSelesai.hashCode) +
        jalur.hashCode +
        kpTujuan.hashCode;

  factory Rute.fromJson(Map<String, dynamic> json) => _$RuteFromJson(json);

  Map<String, dynamic> toJson() => _$RuteToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

