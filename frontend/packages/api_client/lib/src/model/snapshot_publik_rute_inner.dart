//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/fase.dart';
import 'package:smarthaul_api/src/model/line_string.dart';
import 'package:json_annotation/json_annotation.dart';

part 'snapshot_publik_rute_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SnapshotPublikRuteInner {
  /// Returns a new [SnapshotPublikRuteInner] instance.
  SnapshotPublikRuteInner({

     this.fase,

     this.zonaStikerId,

     this.nama,

     this.geom,

     this.kpTujuan,
  });

  @JsonKey(
    
    name: r'fase',
    required: false,
    includeIfNull: false,
  )


  final Fase? fase;



  @JsonKey(
    
    name: r'zona_stiker_id',
    required: false,
    includeIfNull: false,
  )


  final String? zonaStikerId;



  @JsonKey(
    
    name: r'nama',
    required: false,
    includeIfNull: false,
  )


  final String? nama;



  @JsonKey(
    
    name: r'geom',
    required: false,
    includeIfNull: false,
  )


  final LineString? geom;



  @JsonKey(
    
    name: r'kp_tujuan',
    required: false,
    includeIfNull: false,
  )


  final List<String>? kpTujuan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SnapshotPublikRuteInner &&
      other.fase == fase &&
      other.zonaStikerId == zonaStikerId &&
      other.nama == nama &&
      other.geom == geom &&
      other.kpTujuan == kpTujuan;

    @override
    int get hashCode =>
        fase.hashCode +
        zonaStikerId.hashCode +
        nama.hashCode +
        geom.hashCode +
        kpTujuan.hashCode;

  factory SnapshotPublikRuteInner.fromJson(Map<String, dynamic> json) => _$SnapshotPublikRuteInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SnapshotPublikRuteInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

