//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'dasbor_kesehatan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DasborKesehatan {
  /// Returns a new [DasborKesehatan] instance.
  DasborKesehatan({

     this.kunjunganHariIni,

     this.dirujukHariIni,
  });

  @JsonKey(
    
    name: r'kunjungan_hari_ini',
    required: false,
    includeIfNull: false,
  )


  final int? kunjunganHariIni;



  @JsonKey(
    
    name: r'dirujuk_hari_ini',
    required: false,
    includeIfNull: false,
  )


  final int? dirujukHariIni;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DasborKesehatan &&
      other.kunjunganHariIni == kunjunganHariIni &&
      other.dirujukHariIni == dirujukHariIni;

    @override
    int get hashCode =>
        kunjunganHariIni.hashCode +
        dirujukHariIni.hashCode;

  factory DasborKesehatan.fromJson(Map<String, dynamic> json) => _$DasborKesehatanFromJson(json);

  Map<String, dynamic> toJson() => _$DasborKesehatanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

