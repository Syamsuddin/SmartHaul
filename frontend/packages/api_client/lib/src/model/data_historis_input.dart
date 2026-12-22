//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'data_historis_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DataHistorisInput {
  /// Returns a new [DataHistorisInput] instance.
  DataHistorisInput({

    required  this.haulId,

    required  this.metrik,

     this.objekId,

    required  this.nilai,

     this.sumber,
  });

  @JsonKey(
    
    name: r'haul_id',
    required: true,
    includeIfNull: false,
  )


  final String haulId;



  @JsonKey(
    
    name: r'metrik',
    required: true,
    includeIfNull: false,
  )


  final String metrik;



  @JsonKey(
    
    name: r'objek_id',
    required: false,
    includeIfNull: false,
  )


  final String? objekId;



  @JsonKey(
    
    name: r'nilai',
    required: true,
    includeIfNull: false,
  )


  final num nilai;



  @JsonKey(
    
    name: r'sumber',
    required: false,
    includeIfNull: false,
  )


  final String? sumber;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DataHistorisInput &&
      other.haulId == haulId &&
      other.metrik == metrik &&
      other.objekId == objekId &&
      other.nilai == nilai &&
      other.sumber == sumber;

    @override
    int get hashCode =>
        haulId.hashCode +
        metrik.hashCode +
        objekId.hashCode +
        nilai.hashCode +
        sumber.hashCode;

  factory DataHistorisInput.fromJson(Map<String, dynamic> json) => _$DataHistorisInputFromJson(json);

  Map<String, dynamic> toJson() => _$DataHistorisInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

