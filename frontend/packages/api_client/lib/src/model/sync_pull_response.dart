//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/laporan.dart';
import 'package:smarthaul_api/src/model/zona_stiker.dart';
import 'package:smarthaul_api/src/model/haul.dart';
import 'package:smarthaul_api/src/model/sync_pull_response_dihapus_inner.dart';
import 'package:smarthaul_api/src/model/dapur.dart';
import 'package:smarthaul_api/src/model/penugasan.dart';
import 'package:smarthaul_api/src/model/barang.dart';
import 'package:smarthaul_api/src/model/fasilitas_kebersihan.dart';
import 'package:smarthaul_api/src/model/jalur.dart';
import 'package:smarthaul_api/src/model/kantong_parkir.dart';
import 'package:smarthaul_api/src/model/pengumuman.dart';
import 'package:smarthaul_api/src/model/posko_kesehatan.dart';
import 'package:smarthaul_api/src/model/posko.dart';
import 'package:smarthaul_api/src/model/subposko.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sync_pull_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SyncPullResponse {
  /// Returns a new [SyncPullResponse] instance.
  SyncPullResponse({

     this.serverTime,

     this.haul,

     this.penugasan,

     this.kantongParkir,

     this.zonaStiker,

     this.barang,

     this.dapur,

     this.posko,

     this.subposko,

     this.poskoKesehatan,

     this.fasilitasKebersihan,

     this.jalur,

     this.laporanSaya,

     this.pengumuman,

     this.dihapus,
  });

  @JsonKey(
    
    name: r'server_time',
    required: false,
    includeIfNull: false,
  )


  final DateTime? serverTime;



  @JsonKey(
    
    name: r'haul',
    required: false,
    includeIfNull: false,
  )


  final Haul? haul;



  @JsonKey(
    
    name: r'penugasan',
    required: false,
    includeIfNull: false,
  )


  final List<Penugasan>? penugasan;



  @JsonKey(
    
    name: r'kantong_parkir',
    required: false,
    includeIfNull: false,
  )


  final List<KantongParkir>? kantongParkir;



  @JsonKey(
    
    name: r'zona_stiker',
    required: false,
    includeIfNull: false,
  )


  final List<ZonaStiker>? zonaStiker;



  @JsonKey(
    
    name: r'barang',
    required: false,
    includeIfNull: false,
  )


  final List<Barang>? barang;



  @JsonKey(
    
    name: r'dapur',
    required: false,
    includeIfNull: false,
  )


  final List<Dapur>? dapur;



  @JsonKey(
    
    name: r'posko',
    required: false,
    includeIfNull: false,
  )


  final List<Posko>? posko;



  @JsonKey(
    
    name: r'subposko',
    required: false,
    includeIfNull: false,
  )


  final List<Subposko>? subposko;



  @JsonKey(
    
    name: r'posko_kesehatan',
    required: false,
    includeIfNull: false,
  )


  final List<PoskoKesehatan>? poskoKesehatan;



  @JsonKey(
    
    name: r'fasilitas_kebersihan',
    required: false,
    includeIfNull: false,
  )


  final List<FasilitasKebersihan>? fasilitasKebersihan;



  @JsonKey(
    
    name: r'jalur',
    required: false,
    includeIfNull: false,
  )


  final List<Jalur>? jalur;



  @JsonKey(
    
    name: r'laporan_saya',
    required: false,
    includeIfNull: false,
  )


  final List<Laporan>? laporanSaya;



  @JsonKey(
    
    name: r'pengumuman',
    required: false,
    includeIfNull: false,
  )


  final List<Pengumuman>? pengumuman;



  @JsonKey(
    
    name: r'dihapus',
    required: false,
    includeIfNull: false,
  )


  final List<SyncPullResponseDihapusInner>? dihapus;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SyncPullResponse &&
      other.serverTime == serverTime &&
      other.haul == haul &&
      other.penugasan == penugasan &&
      other.kantongParkir == kantongParkir &&
      other.zonaStiker == zonaStiker &&
      other.barang == barang &&
      other.dapur == dapur &&
      other.posko == posko &&
      other.subposko == subposko &&
      other.poskoKesehatan == poskoKesehatan &&
      other.fasilitasKebersihan == fasilitasKebersihan &&
      other.jalur == jalur &&
      other.laporanSaya == laporanSaya &&
      other.pengumuman == pengumuman &&
      other.dihapus == dihapus;

    @override
    int get hashCode =>
        serverTime.hashCode +
        haul.hashCode +
        penugasan.hashCode +
        kantongParkir.hashCode +
        zonaStiker.hashCode +
        barang.hashCode +
        dapur.hashCode +
        posko.hashCode +
        subposko.hashCode +
        poskoKesehatan.hashCode +
        fasilitasKebersihan.hashCode +
        jalur.hashCode +
        laporanSaya.hashCode +
        pengumuman.hashCode +
        dihapus.hashCode;

  factory SyncPullResponse.fromJson(Map<String, dynamic> json) => _$SyncPullResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SyncPullResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

