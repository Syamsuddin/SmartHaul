//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'laporan_input_data_anak.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LaporanInputDataAnak {
  /// Returns a new [LaporanInputDataAnak] instance.
  LaporanInputDataAnak({

     this.nama,

     this.usia,

     this.ciri,

     this.fotoBase64,
  });

  @JsonKey(
    
    name: r'nama',
    required: false,
    includeIfNull: false,
  )


  final String? nama;



  @JsonKey(
    
    name: r'usia',
    required: false,
    includeIfNull: false,
  )


  final int? usia;



  @JsonKey(
    
    name: r'ciri',
    required: false,
    includeIfNull: false,
  )


  final String? ciri;



  @JsonKey(
    
    name: r'foto_base64',
    required: false,
    includeIfNull: false,
  )


  final String? fotoBase64;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LaporanInputDataAnak &&
      other.nama == nama &&
      other.usia == usia &&
      other.ciri == ciri &&
      other.fotoBase64 == fotoBase64;

    @override
    int get hashCode =>
        nama.hashCode +
        usia.hashCode +
        ciri.hashCode +
        fotoBase64.hashCode;

  factory LaporanInputDataAnak.fromJson(Map<String, dynamic> json) => _$LaporanInputDataAnakFromJson(json);

  Map<String, dynamic> toJson() => _$LaporanInputDataAnakToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

