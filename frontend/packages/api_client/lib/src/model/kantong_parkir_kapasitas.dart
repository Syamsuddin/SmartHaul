//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'kantong_parkir_kapasitas.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class KantongParkirKapasitas {
  /// Returns a new [KantongParkirKapasitas] instance.
  KantongParkirKapasitas({

     this.bus,

     this.r4,

     this.r2,
  });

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





    @override
    bool operator ==(Object other) => identical(this, other) || other is KantongParkirKapasitas &&
      other.bus == bus &&
      other.r4 == r4 &&
      other.r2 == r2;

    @override
    int get hashCode =>
        bus.hashCode +
        r4.hashCode +
        r2.hashCode;

  factory KantongParkirKapasitas.fromJson(Map<String, dynamic> json) => _$KantongParkirKapasitasFromJson(json);

  Map<String, dynamic> toJson() => _$KantongParkirKapasitasToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

