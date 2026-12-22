//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'snapshot_publik_pengumuman_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SnapshotPublikPengumumanInner {
  /// Returns a new [SnapshotPublikPengumumanInner] instance.
  SnapshotPublikPengumumanInner({

     this.judul,

     this.isi,

     this.terbitAt,
  });

  @JsonKey(
    
    name: r'judul',
    required: false,
    includeIfNull: false,
  )


  final String? judul;



  @JsonKey(
    
    name: r'isi',
    required: false,
    includeIfNull: false,
  )


  final String? isi;



  @JsonKey(
    
    name: r'terbit_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? terbitAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SnapshotPublikPengumumanInner &&
      other.judul == judul &&
      other.isi == isi &&
      other.terbitAt == terbitAt;

    @override
    int get hashCode =>
        judul.hashCode +
        isi.hashCode +
        terbitAt.hashCode;

  factory SnapshotPublikPengumumanInner.fromJson(Map<String, dynamic> json) => _$SnapshotPublikPengumumanInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SnapshotPublikPengumumanInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

