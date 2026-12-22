//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/jenis_kendaraan.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mutasi_parkir_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MutasiParkirInput {
  /// Returns a new [MutasiParkirInput] instance.
  MutasiParkirInput({

    required  this.arah,

    required  this.jenis,

    required  this.jumlah,

     this.zonaStikerId,

    required  this.clientUuid,

    required  this.waktu,
  });

  @JsonKey(
    
    name: r'arah',
    required: true,
    includeIfNull: false,
  )


  final MutasiParkirInputArahEnum arah;



  @JsonKey(
    
    name: r'jenis',
    required: true,
    includeIfNull: false,
  )


  final JenisKendaraan jenis;



          // minimum: 1
          // maximum: 50
  @JsonKey(
    
    name: r'jumlah',
    required: true,
    includeIfNull: false,
  )


  final int jumlah;



      /// stiker yang terlihat; null = tanpa stiker
  @JsonKey(
    
    name: r'zona_stiker_id',
    required: false,
    includeIfNull: false,
  )


  final String? zonaStikerId;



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
    bool operator ==(Object other) => identical(this, other) || other is MutasiParkirInput &&
      other.arah == arah &&
      other.jenis == jenis &&
      other.jumlah == jumlah &&
      other.zonaStikerId == zonaStikerId &&
      other.clientUuid == clientUuid &&
      other.waktu == waktu;

    @override
    int get hashCode =>
        arah.hashCode +
        jenis.hashCode +
        jumlah.hashCode +
        (zonaStikerId == null ? 0 : zonaStikerId.hashCode) +
        clientUuid.hashCode +
        waktu.hashCode;

  factory MutasiParkirInput.fromJson(Map<String, dynamic> json) => _$MutasiParkirInputFromJson(json);

  Map<String, dynamic> toJson() => _$MutasiParkirInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MutasiParkirInputArahEnum {
@JsonValue(r'masuk')
masuk(r'masuk'),
@JsonValue(r'keluar')
keluar(r'keluar');

const MutasiParkirInputArahEnum(this.value);

final String value;

@override
String toString() => value;
}


