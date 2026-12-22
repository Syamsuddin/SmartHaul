//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'snapshot_publik_tautan_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SnapshotPublikTautanInner {
  /// Returns a new [SnapshotPublikTautanInner] instance.
  SnapshotPublikTautanInner({

     this.label,

     this.url,
  });

  @JsonKey(
    
    name: r'label',
    required: false,
    includeIfNull: false,
  )


  final String? label;



  @JsonKey(
    
    name: r'url',
    required: false,
    includeIfNull: false,
  )


  final String? url;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SnapshotPublikTautanInner &&
      other.label == label &&
      other.url == url;

    @override
    int get hashCode =>
        label.hashCode +
        url.hashCode;

  factory SnapshotPublikTautanInner.fromJson(Map<String, dynamic> json) => _$SnapshotPublikTautanInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SnapshotPublikTautanInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

