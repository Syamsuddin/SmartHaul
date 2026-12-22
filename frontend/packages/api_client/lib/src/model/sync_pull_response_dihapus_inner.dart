//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'sync_pull_response_dihapus_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SyncPullResponseDihapusInner {
  /// Returns a new [SyncPullResponseDihapusInner] instance.
  SyncPullResponseDihapusInner({

     this.tabel,

     this.id,
  });

  @JsonKey(
    
    name: r'tabel',
    required: false,
    includeIfNull: false,
  )


  final String? tabel;



  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SyncPullResponseDihapusInner &&
      other.tabel == tabel &&
      other.id == id;

    @override
    int get hashCode =>
        tabel.hashCode +
        id.hashCode;

  factory SyncPullResponseDihapusInner.fromJson(Map<String, dynamic> json) => _$SyncPullResponseDihapusInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SyncPullResponseDihapusInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

