//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'snapshot_publik_kantong_parkir_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SnapshotPublikKantongParkirInner {
  /// Returns a new [SnapshotPublikKantongParkirInner] instance.
  SnapshotPublikKantongParkirInner({

     this.kode,

     this.nama,

     this.zonaStikerId,

     this.titik,

     this.jarakKm,

     this.shuttle,

     this.status,
  });

  @JsonKey(
    
    name: r'kode',
    required: false,
    includeIfNull: false,
  )


  final String? kode;



  @JsonKey(
    
    name: r'nama',
    required: false,
    includeIfNull: false,
  )


  final String? nama;



  @JsonKey(
    
    name: r'zona_stiker_id',
    required: false,
    includeIfNull: false,
  )


  final String? zonaStikerId;



  @JsonKey(
    
    name: r'titik',
    required: false,
    includeIfNull: false,
  )


  final Point? titik;



  @JsonKey(
    
    name: r'jarak_km',
    required: false,
    includeIfNull: false,
  )


  final num? jarakKm;



  @JsonKey(
    
    name: r'shuttle',
    required: false,
    includeIfNull: false,
  )


  final bool? shuttle;



      /// <75% tersedia; 75–99% hampir penuh; 100% penuh
  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final SnapshotPublikKantongParkirInnerStatusEnum? status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SnapshotPublikKantongParkirInner &&
      other.kode == kode &&
      other.nama == nama &&
      other.zonaStikerId == zonaStikerId &&
      other.titik == titik &&
      other.jarakKm == jarakKm &&
      other.shuttle == shuttle &&
      other.status == status;

    @override
    int get hashCode =>
        kode.hashCode +
        nama.hashCode +
        zonaStikerId.hashCode +
        titik.hashCode +
        jarakKm.hashCode +
        shuttle.hashCode +
        status.hashCode;

  factory SnapshotPublikKantongParkirInner.fromJson(Map<String, dynamic> json) => _$SnapshotPublikKantongParkirInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SnapshotPublikKantongParkirInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

/// <75% tersedia; 75–99% hampir penuh; 100% penuh
enum SnapshotPublikKantongParkirInnerStatusEnum {
    /// <75% tersedia; 75–99% hampir penuh; 100% penuh
@JsonValue(r'tersedia')
tersedia(r'tersedia'),
    /// <75% tersedia; 75–99% hampir penuh; 100% penuh
@JsonValue(r'hampir_penuh')
hampirPenuh(r'hampir_penuh'),
    /// <75% tersedia; 75–99% hampir penuh; 100% penuh
@JsonValue(r'penuh')
penuh(r'penuh');

const SnapshotPublikKantongParkirInnerStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


