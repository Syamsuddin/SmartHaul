//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mutasi_logistik.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MutasiLogistik {
  /// Returns a new [MutasiLogistik] instance.
  MutasiLogistik({

     this.id,

     this.barangId,

     this.arah,

     this.jumlah,

     this.sumberDonatur,

     this.tujuan,

     this.clientUuid,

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
    
    name: r'barang_id',
    required: false,
    includeIfNull: false,
  )


  final String? barangId;



  @JsonKey(
    
    name: r'arah',
    required: false,
    includeIfNull: false,
  )


  final MutasiLogistikArahEnum? arah;



  @JsonKey(
    
    name: r'jumlah',
    required: false,
    includeIfNull: false,
  )


  final num? jumlah;



  @JsonKey(
    
    name: r'sumber_donatur',
    required: false,
    includeIfNull: false,
  )


  final String? sumberDonatur;



  @JsonKey(
    
    name: r'tujuan',
    required: false,
    includeIfNull: false,
  )


  final String? tujuan;



  @JsonKey(
    
    name: r'client_uuid',
    required: false,
    includeIfNull: false,
  )


  final String? clientUuid;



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
    bool operator ==(Object other) => identical(this, other) || other is MutasiLogistik &&
      other.id == id &&
      other.barangId == barangId &&
      other.arah == arah &&
      other.jumlah == jumlah &&
      other.sumberDonatur == sumberDonatur &&
      other.tujuan == tujuan &&
      other.clientUuid == clientUuid &&
      other.waktu == waktu &&
      other.penggunaId == penggunaId;

    @override
    int get hashCode =>
        id.hashCode +
        barangId.hashCode +
        arah.hashCode +
        jumlah.hashCode +
        (sumberDonatur == null ? 0 : sumberDonatur.hashCode) +
        (tujuan == null ? 0 : tujuan.hashCode) +
        clientUuid.hashCode +
        waktu.hashCode +
        penggunaId.hashCode;

  factory MutasiLogistik.fromJson(Map<String, dynamic> json) => _$MutasiLogistikFromJson(json);

  Map<String, dynamic> toJson() => _$MutasiLogistikToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MutasiLogistikArahEnum {
@JsonValue(r'masuk')
masuk(r'masuk'),
@JsonValue(r'keluar')
keluar(r'keluar');

const MutasiLogistikArahEnum(this.value);

final String value;

@override
String toString() => value;
}


