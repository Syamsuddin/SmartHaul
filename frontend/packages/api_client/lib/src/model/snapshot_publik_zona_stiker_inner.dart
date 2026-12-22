//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'snapshot_publik_zona_stiker_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SnapshotPublikZonaStikerInner {
  /// Returns a new [SnapshotPublikZonaStikerInner] instance.
  SnapshotPublikZonaStikerInner({

     this.id,

     this.warna,

     this.nama,

     this.cakupanAsal,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'warna',
    required: false,
    includeIfNull: false,
  )


  final String? warna;



  @JsonKey(
    
    name: r'nama',
    required: false,
    includeIfNull: false,
  )


  final String? nama;



  @JsonKey(
    
    name: r'cakupan_asal',
    required: false,
    includeIfNull: false,
  )


  final List<String>? cakupanAsal;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SnapshotPublikZonaStikerInner &&
      other.id == id &&
      other.warna == warna &&
      other.nama == nama &&
      other.cakupanAsal == cakupanAsal;

    @override
    int get hashCode =>
        id.hashCode +
        warna.hashCode +
        nama.hashCode +
        cakupanAsal.hashCode;

  factory SnapshotPublikZonaStikerInner.fromJson(Map<String, dynamic> json) => _$SnapshotPublikZonaStikerInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SnapshotPublikZonaStikerInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

