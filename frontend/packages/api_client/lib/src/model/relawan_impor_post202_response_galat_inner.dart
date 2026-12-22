//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'relawan_impor_post202_response_galat_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RelawanImporPost202ResponseGalatInner {
  /// Returns a new [RelawanImporPost202ResponseGalatInner] instance.
  RelawanImporPost202ResponseGalatInner({

     this.baris,

     this.pesan,
  });

  @JsonKey(
    
    name: r'baris',
    required: false,
    includeIfNull: false,
  )


  final int? baris;



  @JsonKey(
    
    name: r'pesan',
    required: false,
    includeIfNull: false,
  )


  final String? pesan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RelawanImporPost202ResponseGalatInner &&
      other.baris == baris &&
      other.pesan == pesan;

    @override
    int get hashCode =>
        baris.hashCode +
        pesan.hashCode;

  factory RelawanImporPost202ResponseGalatInner.fromJson(Map<String, dynamic> json) => _$RelawanImporPost202ResponseGalatInnerFromJson(json);

  Map<String, dynamic> toJson() => _$RelawanImporPost202ResponseGalatInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

