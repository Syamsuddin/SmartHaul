//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/status_jalur.dart';
import 'package:json_annotation/json_annotation.dart';

part 'kondisi_jalur_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class KondisiJalurInput {
  /// Returns a new [KondisiJalurInput] instance.
  KondisiJalurInput({

    required  this.status,

     this.catatan,

    required  this.clientUuid,

    required  this.waktu,
  });

  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final StatusJalur status;



  @JsonKey(
    
    name: r'catatan',
    required: false,
    includeIfNull: false,
  )


  final String? catatan;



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





    @override
    bool operator ==(Object other) => identical(this, other) || other is KondisiJalurInput &&
      other.status == status &&
      other.catatan == catatan &&
      other.clientUuid == clientUuid &&
      other.waktu == waktu;

    @override
    int get hashCode =>
        status.hashCode +
        catatan.hashCode +
        clientUuid.hashCode +
        waktu.hashCode;

  factory KondisiJalurInput.fromJson(Map<String, dynamic> json) => _$KondisiJalurInputFromJson(json);

  Map<String, dynamic> toJson() => _$KondisiJalurInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

