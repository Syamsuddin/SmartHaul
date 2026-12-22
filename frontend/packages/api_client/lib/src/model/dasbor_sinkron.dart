//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'dasbor_sinkron.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DasborSinkron {
  /// Returns a new [DasborSinkron] instance.
  DasborSinkron({

     this.perangkatTertunda,

     this.itemTertunda,
  });

  @JsonKey(
    
    name: r'perangkat_tertunda',
    required: false,
    includeIfNull: false,
  )


  final int? perangkatTertunda;



  @JsonKey(
    
    name: r'item_tertunda',
    required: false,
    includeIfNull: false,
  )


  final int? itemTertunda;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DasborSinkron &&
      other.perangkatTertunda == perangkatTertunda &&
      other.itemTertunda == itemTertunda;

    @override
    int get hashCode =>
        perangkatTertunda.hashCode +
        itemTertunda.hashCode;

  factory DasborSinkron.fromJson(Map<String, dynamic> json) => _$DasborSinkronFromJson(json);

  Map<String, dynamic> toJson() => _$DasborSinkronToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

