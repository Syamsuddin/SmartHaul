//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/status_jalur.dart';
import 'package:json_annotation/json_annotation.dart';

part 'kondisi_jalur.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class KondisiJalur {
  /// Returns a new [KondisiJalur] instance.
  KondisiJalur({

     this.id,

     this.jalurId,

     this.status,

     this.catatan,

     this.waktu,

     this.penggunaId,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'jalur_id',
    required: false,
    includeIfNull: false,
  )


  final String? jalurId;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final StatusJalur? status;



  @JsonKey(
    
    name: r'catatan',
    required: false,
    includeIfNull: false,
  )


  final String? catatan;



  @JsonKey(
    
    name: r'waktu',
    required: false,
    includeIfNull: false,
  )


  final DateTime? waktu;



  @JsonKey(
    
    name: r'pengguna_id',
    required: false,
    includeIfNull: false,
  )


  final String? penggunaId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is KondisiJalur &&
      other.id == id &&
      other.jalurId == jalurId &&
      other.status == status &&
      other.catatan == catatan &&
      other.waktu == waktu &&
      other.penggunaId == penggunaId;

    @override
    int get hashCode =>
        id.hashCode +
        jalurId.hashCode +
        status.hashCode +
        (catatan == null ? 0 : catatan.hashCode) +
        waktu.hashCode +
        penggunaId.hashCode;

  factory KondisiJalur.fromJson(Map<String, dynamic> json) => _$KondisiJalurFromJson(json);

  Map<String, dynamic> toJson() => _$KondisiJalurToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

