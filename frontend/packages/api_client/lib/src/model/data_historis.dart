//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'data_historis.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DataHistoris {
  /// Returns a new [DataHistoris] instance.
  DataHistoris({

     this.id,

     this.haulId,

     this.metrik,

     this.objekId,

     this.nilai,

     this.sumber,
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



  @JsonKey(
    
    name: r'metrik',
    required: false,
    includeIfNull: false,
  )


  final String? metrik;



  @JsonKey(
    
    name: r'objek_id',
    required: false,
    includeIfNull: false,
  )


  final String? objekId;



  @JsonKey(
    
    name: r'nilai',
    required: false,
    includeIfNull: false,
  )


  final num? nilai;



  @JsonKey(
    
    name: r'sumber',
    required: false,
    includeIfNull: false,
  )


  final String? sumber;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DataHistoris &&
      other.id == id &&
      other.haulId == haulId &&
      other.metrik == metrik &&
      other.objekId == objekId &&
      other.nilai == nilai &&
      other.sumber == sumber;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        metrik.hashCode +
        (objekId == null ? 0 : objekId.hashCode) +
        nilai.hashCode +
        sumber.hashCode;

  factory DataHistoris.fromJson(Map<String, dynamic> json) => _$DataHistorisFromJson(json);

  Map<String, dynamic> toJson() => _$DataHistorisToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

