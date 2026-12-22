//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/fase.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rekap_kendaraan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RekapKendaraan {
  /// Returns a new [RekapKendaraan] instance.
  RekapKendaraan({

     this.kunci,

     this.label,

     this.fase,

     this.bus,

     this.r4,

     this.r2,

     this.tanpaStiker,
  });

      /// id zona/KP atau jam ISO
  @JsonKey(
    
    name: r'kunci',
    required: false,
    includeIfNull: false,
  )


  final String? kunci;



  @JsonKey(
    
    name: r'label',
    required: false,
    includeIfNull: false,
  )


  final String? label;



  @JsonKey(
    
    name: r'fase',
    required: false,
    includeIfNull: false,
  )


  final Fase? fase;



  @JsonKey(
    
    name: r'bus',
    required: false,
    includeIfNull: false,
  )


  final int? bus;



  @JsonKey(
    
    name: r'r4',
    required: false,
    includeIfNull: false,
  )


  final int? r4;



  @JsonKey(
    
    name: r'r2',
    required: false,
    includeIfNull: false,
  )


  final int? r2;



  @JsonKey(
    
    name: r'tanpa_stiker',
    required: false,
    includeIfNull: false,
  )


  final int? tanpaStiker;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RekapKendaraan &&
      other.kunci == kunci &&
      other.label == label &&
      other.fase == fase &&
      other.bus == bus &&
      other.r4 == r4 &&
      other.r2 == r2 &&
      other.tanpaStiker == tanpaStiker;

    @override
    int get hashCode =>
        kunci.hashCode +
        label.hashCode +
        fase.hashCode +
        bus.hashCode +
        r4.hashCode +
        r2.hashCode +
        tanpaStiker.hashCode;

  factory RekapKendaraan.fromJson(Map<String, dynamic> json) => _$RekapKendaraanFromJson(json);

  Map<String, dynamic> toJson() => _$RekapKendaraanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

