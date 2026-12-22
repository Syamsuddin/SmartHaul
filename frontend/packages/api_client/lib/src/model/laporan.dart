//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/jenis_laporan.dart';
import 'package:smarthaul_api/src/model/prioritas.dart';
import 'package:smarthaul_api/src/model/status_laporan.dart';
import 'package:smarthaul_api/src/model/point.dart';
import 'package:smarthaul_api/src/model/laporan_data_anak.dart';
import 'package:json_annotation/json_annotation.dart';

part 'laporan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Laporan {
  /// Returns a new [Laporan] instance.
  Laporan({

    required  this.id,

     this.haulId,

    required  this.jenis,

    required  this.prioritas,

    required  this.status,

     this.lokasiTeks,

     this.geom,

     this.poskoId,

     this.deskripsi,

     this.sumber,

     this.pelaporNama,

     this.pelaporHp,

     this.dataAnak,

     this.relawanId,

     this.pesanWaId,

    required  this.dibuatAt,

     this.ditugaskanAt,

     this.selesaiAt,

     this.catatan,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'haul_id',
    required: false,
    includeIfNull: false,
  )


  final String? haulId;



  @JsonKey(
    
    name: r'jenis',
    required: true,
    includeIfNull: false,
  )


  final JenisLaporan jenis;



  @JsonKey(
    
    name: r'prioritas',
    required: true,
    includeIfNull: false,
  )


  final Prioritas prioritas;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final StatusLaporan status;



  @JsonKey(
    
    name: r'lokasi_teks',
    required: false,
    includeIfNull: false,
  )


  final String? lokasiTeks;



  @JsonKey(
    
    name: r'geom',
    required: false,
    includeIfNull: false,
  )


  final Point? geom;



  @JsonKey(
    
    name: r'posko_id',
    required: false,
    includeIfNull: false,
  )


  final String? poskoId;



  @JsonKey(
    
    name: r'deskripsi',
    required: false,
    includeIfNull: false,
  )


  final String? deskripsi;



  @JsonKey(
    
    name: r'sumber',
    required: false,
    includeIfNull: false,
  )


  final LaporanSumberEnum? sumber;



  @JsonKey(
    
    name: r'pelapor_nama',
    required: false,
    includeIfNull: false,
  )


  final String? pelaporNama;



      /// hanya admin/koord/relawan yang ditugaskan
  @JsonKey(
    
    name: r'pelapor_hp',
    required: false,
    includeIfNull: false,
  )


  final String? pelaporHp;



  @JsonKey(
    
    name: r'data_anak',
    required: false,
    includeIfNull: false,
  )


  final LaporanDataAnak? dataAnak;



  @JsonKey(
    
    name: r'relawan_id',
    required: false,
    includeIfNull: false,
  )


  final String? relawanId;



  @JsonKey(
    
    name: r'pesan_wa_id',
    required: false,
    includeIfNull: false,
  )


  final String? pesanWaId;



  @JsonKey(
    
    name: r'dibuat_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime dibuatAt;



  @JsonKey(
    
    name: r'ditugaskan_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? ditugaskanAt;



  @JsonKey(
    
    name: r'selesai_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? selesaiAt;



  @JsonKey(
    
    name: r'catatan',
    required: false,
    includeIfNull: false,
  )


  final String? catatan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Laporan &&
      other.id == id &&
      other.haulId == haulId &&
      other.jenis == jenis &&
      other.prioritas == prioritas &&
      other.status == status &&
      other.lokasiTeks == lokasiTeks &&
      other.geom == geom &&
      other.poskoId == poskoId &&
      other.deskripsi == deskripsi &&
      other.sumber == sumber &&
      other.pelaporNama == pelaporNama &&
      other.pelaporHp == pelaporHp &&
      other.dataAnak == dataAnak &&
      other.relawanId == relawanId &&
      other.pesanWaId == pesanWaId &&
      other.dibuatAt == dibuatAt &&
      other.ditugaskanAt == ditugaskanAt &&
      other.selesaiAt == selesaiAt &&
      other.catatan == catatan;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        jenis.hashCode +
        prioritas.hashCode +
        status.hashCode +
        (lokasiTeks == null ? 0 : lokasiTeks.hashCode) +
        (geom == null ? 0 : geom.hashCode) +
        (poskoId == null ? 0 : poskoId.hashCode) +
        deskripsi.hashCode +
        sumber.hashCode +
        (pelaporNama == null ? 0 : pelaporNama.hashCode) +
        (pelaporHp == null ? 0 : pelaporHp.hashCode) +
        dataAnak.hashCode +
        (relawanId == null ? 0 : relawanId.hashCode) +
        (pesanWaId == null ? 0 : pesanWaId.hashCode) +
        dibuatAt.hashCode +
        (ditugaskanAt == null ? 0 : ditugaskanAt.hashCode) +
        (selesaiAt == null ? 0 : selesaiAt.hashCode) +
        (catatan == null ? 0 : catatan.hashCode);

  factory Laporan.fromJson(Map<String, dynamic> json) => _$LaporanFromJson(json);

  Map<String, dynamic> toJson() => _$LaporanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum LaporanSumberEnum {
@JsonValue(r'aplikasi')
aplikasi(r'aplikasi'),
@JsonValue(r'wa')
wa(r'wa'),
@JsonValue(r'telepon')
telepon(r'telepon'),
@JsonValue(r'langsung')
langsung(r'langsung');

const LaporanSumberEnum(this.value);

final String value;

@override
String toString() => value;
}


