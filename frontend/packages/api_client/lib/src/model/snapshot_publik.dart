//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/snapshot_publik_zona_stiker_inner.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_kantong_parkir_inner.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_tautan_inner.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_haul.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_rute_inner.dart';
import 'package:smarthaul_api/src/model/feature_collection.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_jalur_ditutup_inner.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_pengumuman_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'snapshot_publik.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SnapshotPublik {
  /// Returns a new [SnapshotPublik] instance.
  SnapshotPublik({

    required  this.dibuatAt,

    required  this.haul,

     this.zonaStiker,

     this.kantongParkir,

     this.rute,

     this.jalurDitutup,

     this.titik,

     this.pengumuman,

     this.tautan,
  });

  @JsonKey(
    
    name: r'dibuat_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime dibuatAt;



  @JsonKey(
    
    name: r'haul',
    required: true,
    includeIfNull: false,
  )


  final SnapshotPublikHaul haul;



  @JsonKey(
    
    name: r'zona_stiker',
    required: false,
    includeIfNull: false,
  )


  final List<SnapshotPublikZonaStikerInner>? zonaStiker;



  @JsonKey(
    
    name: r'kantong_parkir',
    required: false,
    includeIfNull: false,
  )


  final List<SnapshotPublikKantongParkirInner>? kantongParkir;



  @JsonKey(
    
    name: r'rute',
    required: false,
    includeIfNull: false,
  )


  final List<SnapshotPublikRuteInner>? rute;



  @JsonKey(
    
    name: r'jalur_ditutup',
    required: false,
    includeIfNull: false,
  )


  final List<SnapshotPublikJalurDitutupInner>? jalurDitutup;



      /// posko, subposko, penginapan, posko kesehatan, fasilitas kebersihan: KOLOM TAMPILAN SAJA
  @JsonKey(
    
    name: r'titik',
    required: false,
    includeIfNull: false,
  )


  final FeatureCollection? titik;



  @JsonKey(
    
    name: r'pengumuman',
    required: false,
    includeIfNull: false,
  )


  final List<SnapshotPublikPengumumanInner>? pengumuman;



      /// CCTV dan tautan resmi lain
  @JsonKey(
    
    name: r'tautan',
    required: false,
    includeIfNull: false,
  )


  final List<SnapshotPublikTautanInner>? tautan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SnapshotPublik &&
      other.dibuatAt == dibuatAt &&
      other.haul == haul &&
      other.zonaStiker == zonaStiker &&
      other.kantongParkir == kantongParkir &&
      other.rute == rute &&
      other.jalurDitutup == jalurDitutup &&
      other.titik == titik &&
      other.pengumuman == pengumuman &&
      other.tautan == tautan;

    @override
    int get hashCode =>
        dibuatAt.hashCode +
        haul.hashCode +
        zonaStiker.hashCode +
        kantongParkir.hashCode +
        rute.hashCode +
        jalurDitutup.hashCode +
        titik.hashCode +
        pengumuman.hashCode +
        tautan.hashCode;

  factory SnapshotPublik.fromJson(Map<String, dynamic> json) => _$SnapshotPublikFromJson(json);

  Map<String, dynamic> toJson() => _$SnapshotPublikToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

