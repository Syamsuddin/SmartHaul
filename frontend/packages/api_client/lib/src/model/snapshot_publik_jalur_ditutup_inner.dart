//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/status_jalur.dart';
import 'package:json_annotation/json_annotation.dart';

part 'snapshot_publik_jalur_ditutup_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SnapshotPublikJalurDitutupInner {
  /// Returns a new [SnapshotPublikJalurDitutupInner] instance.
  SnapshotPublikJalurDitutupInner({

     this.kode,

     this.nama,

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
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final StatusJalur? status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SnapshotPublikJalurDitutupInner &&
      other.kode == kode &&
      other.nama == nama &&
      other.status == status;

    @override
    int get hashCode =>
        kode.hashCode +
        nama.hashCode +
        status.hashCode;

  factory SnapshotPublikJalurDitutupInner.fromJson(Map<String, dynamic> json) => _$SnapshotPublikJalurDitutupInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SnapshotPublikJalurDitutupInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

