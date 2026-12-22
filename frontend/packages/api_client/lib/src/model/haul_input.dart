//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/fase.dart';
import 'package:json_annotation/json_annotation.dart';

part 'haul_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class HaulInput {
  /// Returns a new [HaulInput] instance.
  HaulInput({

     this.ke,

     this.nama,

     this.tanggalPuncak,

     this.status,

     this.faseAktif,
  });

  @JsonKey(
    
    name: r'ke',
    required: false,
    includeIfNull: false,
  )


  final int? ke;



  @JsonKey(
    
    name: r'nama',
    required: false,
    includeIfNull: false,
  )


  final String? nama;



  @JsonKey(
    
    name: r'tanggal_puncak',
    required: false,
    includeIfNull: false,
  )


  final DateTime? tanggalPuncak;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final HaulInputStatusEnum? status;



  @JsonKey(
    
    name: r'fase_aktif',
    required: false,
    includeIfNull: false,
  )


  final Fase? faseAktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is HaulInput &&
      other.ke == ke &&
      other.nama == nama &&
      other.tanggalPuncak == tanggalPuncak &&
      other.status == status &&
      other.faseAktif == faseAktif;

    @override
    int get hashCode =>
        ke.hashCode +
        nama.hashCode +
        tanggalPuncak.hashCode +
        status.hashCode +
        faseAktif.hashCode;

  factory HaulInput.fromJson(Map<String, dynamic> json) => _$HaulInputFromJson(json);

  Map<String, dynamic> toJson() => _$HaulInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum HaulInputStatusEnum {
@JsonValue(r'persiapan')
persiapan(r'persiapan'),
@JsonValue(r'aktif')
aktif(r'aktif'),
@JsonValue(r'selesai')
selesai(r'selesai');

const HaulInputStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


