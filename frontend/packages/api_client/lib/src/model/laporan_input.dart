//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/jenis_laporan.dart';
import 'package:smarthaul_api/src/model/prioritas.dart';
import 'package:smarthaul_api/src/model/laporan_input_data_anak.dart';
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'laporan_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LaporanInput {
  /// Returns a new [LaporanInput] instance.
  LaporanInput({

     this.haulId,

    required  this.jenis,

     this.prioritas,

     this.lokasiTeks,

     this.geom,

     this.poskoId,

    required  this.deskripsi,

     this.sumber,

     this.pelaporNama,

     this.pelaporHp,

     this.dataAnak,

    required  this.clientUuid,

    required  this.waktu,
  });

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
    required: false,
    includeIfNull: false,
  )


  final Prioritas? prioritas;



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
    required: true,
    includeIfNull: false,
  )


  final String deskripsi;



  @JsonKey(
    
    name: r'sumber',
    required: false,
    includeIfNull: false,
  )


  final LaporanInputSumberEnum? sumber;



  @JsonKey(
    
    name: r'pelapor_nama',
    required: false,
    includeIfNull: false,
  )


  final String? pelaporNama;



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


  final LaporanInputDataAnak? dataAnak;



  @JsonKey(
    
    name: r'client_uuid',
    required: true,
    includeIfNull: false,
  )


  final String clientUuid;



  @JsonKey(
    
    name: r'waktu',
    required: true,
    includeIfNull: false,
  )


  final DateTime waktu;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LaporanInput &&
      other.haulId == haulId &&
      other.jenis == jenis &&
      other.prioritas == prioritas &&
      other.lokasiTeks == lokasiTeks &&
      other.geom == geom &&
      other.poskoId == poskoId &&
      other.deskripsi == deskripsi &&
      other.sumber == sumber &&
      other.pelaporNama == pelaporNama &&
      other.pelaporHp == pelaporHp &&
      other.dataAnak == dataAnak &&
      other.clientUuid == clientUuid &&
      other.waktu == waktu;

    @override
    int get hashCode =>
        haulId.hashCode +
        jenis.hashCode +
        prioritas.hashCode +
        lokasiTeks.hashCode +
        geom.hashCode +
        poskoId.hashCode +
        deskripsi.hashCode +
        sumber.hashCode +
        pelaporNama.hashCode +
        pelaporHp.hashCode +
        dataAnak.hashCode +
        clientUuid.hashCode +
        waktu.hashCode;

  factory LaporanInput.fromJson(Map<String, dynamic> json) => _$LaporanInputFromJson(json);

  Map<String, dynamic> toJson() => _$LaporanInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum LaporanInputSumberEnum {
@JsonValue(r'aplikasi')
aplikasi(r'aplikasi'),
@JsonValue(r'wa')
wa(r'wa'),
@JsonValue(r'telepon')
telepon(r'telepon'),
@JsonValue(r'langsung')
langsung(r'langsung');

const LaporanInputSumberEnum(this.value);

final String value;

@override
String toString() => value;
}


