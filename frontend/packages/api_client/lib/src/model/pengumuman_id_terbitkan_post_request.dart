//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'pengumuman_id_terbitkan_post_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PengumumanIdTerbitkanPostRequest {
  /// Returns a new [PengumumanIdTerbitkanPostRequest] instance.
  PengumumanIdTerbitkanPostRequest({

    required  this.konfirmasi,
  });

      /// Harus true; FE menampilkan dialog konfirmasi
  @JsonKey(
    
    name: r'konfirmasi',
    required: true,
    includeIfNull: false,
  )


  final bool konfirmasi;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PengumumanIdTerbitkanPostRequest &&
      other.konfirmasi == konfirmasi;

    @override
    int get hashCode =>
        konfirmasi.hashCode;

  factory PengumumanIdTerbitkanPostRequest.fromJson(Map<String, dynamic> json) => _$PengumumanIdTerbitkanPostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PengumumanIdTerbitkanPostRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

