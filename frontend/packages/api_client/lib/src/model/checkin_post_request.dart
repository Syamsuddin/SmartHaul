//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'checkin_post_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CheckinPostRequest {
  /// Returns a new [CheckinPostRequest] instance.
  CheckinPostRequest({

    required  this.qrToken,

     this.penugasanId,

    required  this.clientUuid,

    required  this.waktu,

     this.lat,

     this.lng,
  });

  @JsonKey(
    
    name: r'qr_token',
    required: true,
    includeIfNull: false,
  )


  final String qrToken;



  @JsonKey(
    
    name: r'penugasan_id',
    required: false,
    includeIfNull: false,
  )


  final String? penugasanId;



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



  @JsonKey(
    
    name: r'lat',
    required: false,
    includeIfNull: false,
  )


  final num? lat;



  @JsonKey(
    
    name: r'lng',
    required: false,
    includeIfNull: false,
  )


  final num? lng;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CheckinPostRequest &&
      other.qrToken == qrToken &&
      other.penugasanId == penugasanId &&
      other.clientUuid == clientUuid &&
      other.waktu == waktu &&
      other.lat == lat &&
      other.lng == lng;

    @override
    int get hashCode =>
        qrToken.hashCode +
        penugasanId.hashCode +
        clientUuid.hashCode +
        waktu.hashCode +
        lat.hashCode +
        lng.hashCode;

  factory CheckinPostRequest.fromJson(Map<String, dynamic> json) => _$CheckinPostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CheckinPostRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

