//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/rekap_baris_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rekap.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Rekap {
  /// Returns a new [Rekap] instance.
  Rekap({

     this.kelompok,

     this.baris,
  });

  @JsonKey(
    
    name: r'kelompok',
    required: false,
    includeIfNull: false,
  )


  final String? kelompok;



  @JsonKey(
    
    name: r'baris',
    required: false,
    includeIfNull: false,
  )


  final List<RekapBarisInner>? baris;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Rekap &&
      other.kelompok == kelompok &&
      other.baris == baris;

    @override
    int get hashCode =>
        kelompok.hashCode +
        baris.hashCode;

  factory Rekap.fromJson(Map<String, dynamic> json) => _$RekapFromJson(json);

  Map<String, dynamic> toJson() => _$RekapToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

