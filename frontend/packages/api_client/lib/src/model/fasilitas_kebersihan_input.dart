//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/point.dart';
import 'package:smarthaul_api/src/model/jenis_fasilitas.dart';
import 'package:smarthaul_api/src/model/kondisi_fasilitas.dart';
import 'package:json_annotation/json_annotation.dart';

part 'fasilitas_kebersihan_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FasilitasKebersihanInput {
  /// Returns a new [FasilitasKebersihanInput] instance.
  FasilitasKebersihanInput({

     this.haulId,

     this.jenis,

     this.nama,

     this.geom,

     this.kondisi,

     this.clientUuid,

     this.waktu,

     this.aktif,
  });

  @JsonKey(
    
    name: r'haul_id',
    required: false,
    includeIfNull: false,
  )


  final String? haulId;



  @JsonKey(
    
    name: r'jenis',
    required: false,
    includeIfNull: false,
  )


  final JenisFasilitas? jenis;



  @JsonKey(
    
    name: r'nama',
    required: false,
    includeIfNull: false,
  )


  final String? nama;



  @JsonKey(
    
    name: r'geom',
    required: false,
    includeIfNull: false,
  )


  final Point? geom;



  @JsonKey(
    
    name: r'kondisi',
    required: false,
    includeIfNull: false,
  )


  final KondisiFasilitas? kondisi;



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
    
    name: r'aktif',
    required: false,
    includeIfNull: false,
  )


  final bool? aktif;





    @override
    bool operator ==(Object other) => identical(this, other) || other is FasilitasKebersihanInput &&
      other.haulId == haulId &&
      other.jenis == jenis &&
      other.nama == nama &&
      other.geom == geom &&
      other.kondisi == kondisi &&
      other.clientUuid == clientUuid &&
      other.waktu == waktu &&
      other.aktif == aktif;

    @override
    int get hashCode =>
        haulId.hashCode +
        jenis.hashCode +
        nama.hashCode +
        geom.hashCode +
        kondisi.hashCode +
        clientUuid.hashCode +
        waktu.hashCode +
        aktif.hashCode;

  factory FasilitasKebersihanInput.fromJson(Map<String, dynamic> json) => _$FasilitasKebersihanInputFromJson(json);

  Map<String, dynamic> toJson() => _$FasilitasKebersihanInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

