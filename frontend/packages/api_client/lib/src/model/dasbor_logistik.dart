//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'dasbor_logistik.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DasborLogistik {
  /// Returns a new [DasborLogistik] instance.
  DasborLogistik({

     this.barangDiBawahAmbang,
  });

  @JsonKey(
    
    name: r'barang_di_bawah_ambang',
    required: false,
    includeIfNull: false,
  )


  final int? barangDiBawahAmbang;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DasborLogistik &&
      other.barangDiBawahAmbang == barangDiBawahAmbang;

    @override
    int get hashCode =>
        barangDiBawahAmbang.hashCode;

  factory DasborLogistik.fromJson(Map<String, dynamic> json) => _$DasborLogistikFromJson(json);

  Map<String, dynamic> toJson() => _$DasborLogistikToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

