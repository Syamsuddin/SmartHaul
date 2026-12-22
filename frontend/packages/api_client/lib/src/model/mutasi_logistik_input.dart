//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mutasi_logistik_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MutasiLogistikInput {
  /// Returns a new [MutasiLogistikInput] instance.
  MutasiLogistikInput({

    required  this.barangId,

    required  this.arah,

    required  this.jumlah,

     this.sumberDonatur,

     this.tujuan,

    required  this.clientUuid,

    required  this.waktu,
  });

  @JsonKey(
    
    name: r'barang_id',
    required: true,
    includeIfNull: false,
  )


  final String barangId;



  @JsonKey(
    
    name: r'arah',
    required: true,
    includeIfNull: false,
  )


  final MutasiLogistikInputArahEnum arah;



  @JsonKey(
    
    name: r'jumlah',
    required: true,
    includeIfNull: false,
  )


  final num jumlah;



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
    required: true,
    includeIfNull: false,
  )


  final String clientUuid;



  @JsonKey(
    
    name: r'waktu',
    required: true,
    includeIfNull: false,
  )


  final DateTime waktu;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MutasiLogistikInput &&
      other.barangId == barangId &&
      other.arah == arah &&
      other.jumlah == jumlah &&
      other.sumberDonatur == sumberDonatur &&
      other.tujuan == tujuan &&
      other.clientUuid == clientUuid &&
      other.waktu == waktu;

    @override
    int get hashCode =>
        barangId.hashCode +
        arah.hashCode +
        jumlah.hashCode +
        sumberDonatur.hashCode +
        tujuan.hashCode +
        clientUuid.hashCode +
        waktu.hashCode;

  factory MutasiLogistikInput.fromJson(Map<String, dynamic> json) => _$MutasiLogistikInputFromJson(json);

  Map<String, dynamic> toJson() => _$MutasiLogistikInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MutasiLogistikInputArahEnum {
@JsonValue(r'masuk')
masuk(r'masuk'),
@JsonValue(r'keluar')
keluar(r'keluar');

const MutasiLogistikInputArahEnum(this.value);

final String value;

@override
String toString() => value;
}


