//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/prioritas.dart';
import 'package:smarthaul_api/src/model/status_laporan.dart';
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'laporan_patch.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LaporanPatch {
  /// Returns a new [LaporanPatch] instance.
  LaporanPatch({

     this.status,

     this.prioritas,

     this.catatan,

     this.lokasiTeks,

     this.geom,
  });

  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final StatusLaporan? status;



  @JsonKey(
    
    name: r'prioritas',
    required: false,
    includeIfNull: false,
  )


  final Prioritas? prioritas;



  @JsonKey(
    
    name: r'catatan',
    required: false,
    includeIfNull: false,
  )


  final String? catatan;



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





    @override
    bool operator ==(Object other) => identical(this, other) || other is LaporanPatch &&
      other.status == status &&
      other.prioritas == prioritas &&
      other.catatan == catatan &&
      other.lokasiTeks == lokasiTeks &&
      other.geom == geom;

    @override
    int get hashCode =>
        status.hashCode +
        prioritas.hashCode +
        catatan.hashCode +
        lokasiTeks.hashCode +
        geom.hashCode;

  factory LaporanPatch.fromJson(Map<String, dynamic> json) => _$LaporanPatchFromJson(json);

  Map<String, dynamic> toJson() => _$LaporanPatchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

