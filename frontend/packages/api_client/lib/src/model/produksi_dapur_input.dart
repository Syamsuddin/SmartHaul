//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'produksi_dapur_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProduksiDapurInput {
  /// Returns a new [ProduksiDapurInput] instance.
  ProduksiDapurInput({

     this.porsiMasak,

     this.porsiSalur,

    required  this.clientUuid,

    required  this.waktu,
  });

          // minimum: 0
  @JsonKey(
    
    name: r'porsi_masak',
    required: false,
    includeIfNull: false,
  )


  final int? porsiMasak;



          // minimum: 0
  @JsonKey(
    
    name: r'porsi_salur',
    required: false,
    includeIfNull: false,
  )


  final int? porsiSalur;



  @JsonKey(
    
    name: r'client_uuid',
    required: true,
    includeIfNull: false,
  )


  final String clientUuid;



  @JsonKey(
    
    name: r'waktu',
    required: true,
    includeIfNull: false,
  )


  final DateTime waktu;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProduksiDapurInput &&
      other.porsiMasak == porsiMasak &&
      other.porsiSalur == porsiSalur &&
      other.clientUuid == clientUuid &&
      other.waktu == waktu;

    @override
    int get hashCode =>
        porsiMasak.hashCode +
        porsiSalur.hashCode +
        clientUuid.hashCode +
        waktu.hashCode;

  factory ProduksiDapurInput.fromJson(Map<String, dynamic> json) => _$ProduksiDapurInputFromJson(json);

  Map<String, dynamic> toJson() => _$ProduksiDapurInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

