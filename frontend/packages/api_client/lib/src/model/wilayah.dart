//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'wilayah.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Wilayah {
  /// Returns a new [Wilayah] instance.
  Wilayah({

     this.id,

     this.kode,

     this.nama,

     this.kecamatanId,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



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
    
    name: r'kecamatan_id',
    required: false,
    includeIfNull: false,
  )


  final String? kecamatanId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Wilayah &&
      other.id == id &&
      other.kode == kode &&
      other.nama == nama &&
      other.kecamatanId == kecamatanId;

    @override
    int get hashCode =>
        id.hashCode +
        kode.hashCode +
        nama.hashCode +
        (kecamatanId == null ? 0 : kecamatanId.hashCode);

  factory Wilayah.fromJson(Map<String, dynamic> json) => _$WilayahFromJson(json);

  Map<String, dynamic> toJson() => _$WilayahToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

