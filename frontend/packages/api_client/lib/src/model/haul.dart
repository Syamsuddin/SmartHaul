//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/fase.dart';
import 'package:json_annotation/json_annotation.dart';

part 'haul.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Haul {
  /// Returns a new [Haul] instance.
  Haul({

    required  this.id,

    required  this.ke,

    required  this.nama,

     this.tanggalPuncak,

    required  this.status,

     this.faseAktif,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'ke',
    required: true,
    includeIfNull: false,
  )


  final int ke;



  @JsonKey(
    
    name: r'nama',
    required: true,
    includeIfNull: false,
  )


  final String nama;



  @JsonKey(
    
    name: r'tanggal_puncak',
    required: false,
    includeIfNull: false,
  )


  final DateTime? tanggalPuncak;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final HaulStatusEnum status;



  @JsonKey(
    
    name: r'fase_aktif',
    required: false,
    includeIfNull: false,
  )


  final Fase? faseAktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Haul &&
      other.id == id &&
      other.ke == ke &&
      other.nama == nama &&
      other.tanggalPuncak == tanggalPuncak &&
      other.status == status &&
      other.faseAktif == faseAktif;

    @override
    int get hashCode =>
        id.hashCode +
        ke.hashCode +
        nama.hashCode +
        (tanggalPuncak == null ? 0 : tanggalPuncak.hashCode) +
        status.hashCode +
        (faseAktif == null ? 0 : faseAktif.hashCode);

  factory Haul.fromJson(Map<String, dynamic> json) => _$HaulFromJson(json);

  Map<String, dynamic> toJson() => _$HaulToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum HaulStatusEnum {
@JsonValue(r'persiapan')
persiapan(r'persiapan'),
@JsonValue(r'aktif')
aktif(r'aktif'),
@JsonValue(r'selesai')
selesai(r'selesai');

const HaulStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


