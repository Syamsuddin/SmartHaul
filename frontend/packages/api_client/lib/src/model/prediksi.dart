//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'prediksi.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Prediksi {
  /// Returns a new [Prediksi] instance.
  Prediksi({

     this.id,

     this.haulId,

     this.objek,

     this.nilai,

     this.rentangBawah,

     this.rentangAtas,

     this.metode,

     this.penjelasanAi,

     this.dihitungAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'haul_id',
    required: false,
    includeIfNull: false,
  )


  final String? haulId;



      /// mis. kp:KP-07, barang:air_mineral, dapur:total
  @JsonKey(
    
    name: r'objek',
    required: false,
    includeIfNull: false,
  )


  final String? objek;



  @JsonKey(
    
    name: r'nilai',
    required: false,
    includeIfNull: false,
  )


  final num? nilai;



  @JsonKey(
    
    name: r'rentang_bawah',
    required: false,
    includeIfNull: false,
  )


  final num? rentangBawah;



  @JsonKey(
    
    name: r'rentang_atas',
    required: false,
    includeIfNull: false,
  )


  final num? rentangAtas;



  @JsonKey(
    
    name: r'metode',
    required: false,
    includeIfNull: false,
  )


  final String? metode;



  @JsonKey(
    
    name: r'penjelasan_ai',
    required: false,
    includeIfNull: false,
  )


  final String? penjelasanAi;



  @JsonKey(
    
    name: r'dihitung_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? dihitungAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Prediksi &&
      other.id == id &&
      other.haulId == haulId &&
      other.objek == objek &&
      other.nilai == nilai &&
      other.rentangBawah == rentangBawah &&
      other.rentangAtas == rentangAtas &&
      other.metode == metode &&
      other.penjelasanAi == penjelasanAi &&
      other.dihitungAt == dihitungAt;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        objek.hashCode +
        nilai.hashCode +
        rentangBawah.hashCode +
        rentangAtas.hashCode +
        metode.hashCode +
        (penjelasanAi == null ? 0 : penjelasanAi.hashCode) +
        dihitungAt.hashCode;

  factory Prediksi.fromJson(Map<String, dynamic> json) => _$PrediksiFromJson(json);

  Map<String, dynamic> toJson() => _$PrediksiToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

