//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'laporan_id_tugaskan_post_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LaporanIdTugaskanPostRequest {
  /// Returns a new [LaporanIdTugaskanPostRequest] instance.
  LaporanIdTugaskanPostRequest({

    required  this.relawanId,

     this.catatan,
  });

  @JsonKey(
    
    name: r'relawan_id',
    required: true,
    includeIfNull: false,
  )


  final String relawanId;



  @JsonKey(
    
    name: r'catatan',
    required: false,
    includeIfNull: false,
  )


  final String? catatan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LaporanIdTugaskanPostRequest &&
      other.relawanId == relawanId &&
      other.catatan == catatan;

    @override
    int get hashCode =>
        relawanId.hashCode +
        catatan.hashCode;

  factory LaporanIdTugaskanPostRequest.fromJson(Map<String, dynamic> json) => _$LaporanIdTugaskanPostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LaporanIdTugaskanPostRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

