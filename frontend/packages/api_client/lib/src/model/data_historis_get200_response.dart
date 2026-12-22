//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/data_historis.dart';
import 'package:json_annotation/json_annotation.dart';

part 'data_historis_get200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DataHistorisGet200Response {
  /// Returns a new [DataHistorisGet200Response] instance.
  DataHistorisGet200Response({

     this.data,
  });

  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<DataHistoris>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DataHistorisGet200Response &&
      other.data == data;

    @override
    int get hashCode =>
        data.hashCode;

  factory DataHistorisGet200Response.fromJson(Map<String, dynamic> json) => _$DataHistorisGet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DataHistorisGet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

