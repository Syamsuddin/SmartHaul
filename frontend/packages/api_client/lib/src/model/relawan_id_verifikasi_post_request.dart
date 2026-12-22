//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'relawan_id_verifikasi_post_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RelawanIdVerifikasiPostRequest {
  /// Returns a new [RelawanIdVerifikasiPostRequest] instance.
  RelawanIdVerifikasiPostRequest({

    required  this.keputusan,

     this.catatan,
  });

  @JsonKey(
    
    name: r'keputusan',
    required: true,
    includeIfNull: false,
  )


  final RelawanIdVerifikasiPostRequestKeputusanEnum keputusan;



  @JsonKey(
    
    name: r'catatan',
    required: false,
    includeIfNull: false,
  )


  final String? catatan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RelawanIdVerifikasiPostRequest &&
      other.keputusan == keputusan &&
      other.catatan == catatan;

    @override
    int get hashCode =>
        keputusan.hashCode +
        catatan.hashCode;

  factory RelawanIdVerifikasiPostRequest.fromJson(Map<String, dynamic> json) => _$RelawanIdVerifikasiPostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RelawanIdVerifikasiPostRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum RelawanIdVerifikasiPostRequestKeputusanEnum {
@JsonValue(r'aktif')
aktif(r'aktif'),
@JsonValue(r'ditolak')
ditolak(r'ditolak');

const RelawanIdVerifikasiPostRequestKeputusanEnum(this.value);

final String value;

@override
String toString() => value;
}


