//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'kunjungan_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class KunjunganInput {
  /// Returns a new [KunjunganInput] instance.
  KunjunganInput({

    required  this.jam,

    required  this.jumlah,

     this.kategoriKeluhan,

     this.dirujuk,

    required  this.clientUuid,
  });

      /// dibulatkan ke jam
  @JsonKey(
    
    name: r'jam',
    required: true,
    includeIfNull: false,
  )


  final DateTime jam;



          // minimum: 0
  @JsonKey(
    
    name: r'jumlah',
    required: true,
    includeIfNull: false,
  )


  final int jumlah;



  @JsonKey(
    
    name: r'kategori_keluhan',
    required: false,
    includeIfNull: false,
  )


  final String? kategoriKeluhan;



          // minimum: 0
  @JsonKey(
    
    name: r'dirujuk',
    required: false,
    includeIfNull: false,
  )


  final int? dirujuk;



  @JsonKey(
    
    name: r'client_uuid',
    required: true,
    includeIfNull: false,
  )


  final String clientUuid;





    @override
    bool operator ==(Object other) => identical(this, other) || other is KunjunganInput &&
      other.jam == jam &&
      other.jumlah == jumlah &&
      other.kategoriKeluhan == kategoriKeluhan &&
      other.dirujuk == dirujuk &&
      other.clientUuid == clientUuid;

    @override
    int get hashCode =>
        jam.hashCode +
        jumlah.hashCode +
        kategoriKeluhan.hashCode +
        dirujuk.hashCode +
        clientUuid.hashCode;

  factory KunjunganInput.fromJson(Map<String, dynamic> json) => _$KunjunganInputFromJson(json);

  Map<String, dynamic> toJson() => _$KunjunganInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

