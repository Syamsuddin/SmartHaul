//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'dasbor_laporan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DasborLaporan {
  /// Returns a new [DasborLaporan] instance.
  DasborLaporan({

     this.baru,

     this.ditugaskan,

     this.ditangani,

     this.selesaiHariIni,

     this.medianMenitKeTugas,

     this.daruratTerbuka,
  });

  @JsonKey(
    
    name: r'baru',
    required: false,
    includeIfNull: false,
  )


  final int? baru;



  @JsonKey(
    
    name: r'ditugaskan',
    required: false,
    includeIfNull: false,
  )


  final int? ditugaskan;



  @JsonKey(
    
    name: r'ditangani',
    required: false,
    includeIfNull: false,
  )


  final int? ditangani;



  @JsonKey(
    
    name: r'selesai_hari_ini',
    required: false,
    includeIfNull: false,
  )


  final int? selesaiHariIni;



  @JsonKey(
    
    name: r'median_menit_ke_tugas',
    required: false,
    includeIfNull: false,
  )


  final num? medianMenitKeTugas;



  @JsonKey(
    
    name: r'darurat_terbuka',
    required: false,
    includeIfNull: false,
  )


  final int? daruratTerbuka;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DasborLaporan &&
      other.baru == baru &&
      other.ditugaskan == ditugaskan &&
      other.ditangani == ditangani &&
      other.selesaiHariIni == selesaiHariIni &&
      other.medianMenitKeTugas == medianMenitKeTugas &&
      other.daruratTerbuka == daruratTerbuka;

    @override
    int get hashCode =>
        baru.hashCode +
        ditugaskan.hashCode +
        ditangani.hashCode +
        selesaiHariIni.hashCode +
        (medianMenitKeTugas == null ? 0 : medianMenitKeTugas.hashCode) +
        daruratTerbuka.hashCode;

  factory DasborLaporan.fromJson(Map<String, dynamic> json) => _$DasborLaporanFromJson(json);

  Map<String, dynamic> toJson() => _$DasborLaporanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

