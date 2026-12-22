//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'laporan_data_anak.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LaporanDataAnak {
  /// Returns a new [LaporanDataAnak] instance.
  LaporanDataAnak({

     this.nama,

     this.usia,

     this.ciri,

     this.fotoUrl,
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
    
    name: r'foto_url',
    required: false,
    includeIfNull: false,
  )


  final String? fotoUrl;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LaporanDataAnak &&
      other.nama == nama &&
      other.usia == usia &&
      other.ciri == ciri &&
      other.fotoUrl == fotoUrl;

    @override
    int get hashCode =>
        nama.hashCode +
        usia.hashCode +
        ciri.hashCode +
        fotoUrl.hashCode;

  factory LaporanDataAnak.fromJson(Map<String, dynamic> json) => _$LaporanDataAnakFromJson(json);

  Map<String, dynamic> toJson() => _$LaporanDataAnakToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

