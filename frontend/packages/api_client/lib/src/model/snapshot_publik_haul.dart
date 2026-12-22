//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/fase.dart';
import 'package:json_annotation/json_annotation.dart';

part 'snapshot_publik_haul.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SnapshotPublikHaul {
  /// Returns a new [SnapshotPublikHaul] instance.
  SnapshotPublikHaul({

     this.ke,

     this.nama,

     this.tanggalPuncak,

     this.faseAktif,
  });

  @JsonKey(
    
    name: r'ke',
    required: false,
    includeIfNull: false,
  )


  final int? ke;



  @JsonKey(
    
    name: r'nama',
    required: false,
    includeIfNull: false,
  )


  final String? nama;



  @JsonKey(
    
    name: r'tanggal_puncak',
    required: false,
    includeIfNull: false,
  )


  final DateTime? tanggalPuncak;



  @JsonKey(
    
    name: r'fase_aktif',
    required: false,
    includeIfNull: false,
  )


  final Fase? faseAktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SnapshotPublikHaul &&
      other.ke == ke &&
      other.nama == nama &&
      other.tanggalPuncak == tanggalPuncak &&
      other.faseAktif == faseAktif;

    @override
    int get hashCode =>
        ke.hashCode +
        nama.hashCode +
        tanggalPuncak.hashCode +
        faseAktif.hashCode;

  factory SnapshotPublikHaul.fromJson(Map<String, dynamic> json) => _$SnapshotPublikHaulFromJson(json);

  Map<String, dynamic> toJson() => _$SnapshotPublikHaulToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

