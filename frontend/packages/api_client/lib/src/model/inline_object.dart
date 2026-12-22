//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/organisasi.dart';
import 'package:json_annotation/json_annotation.dart';

part 'inline_object.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class InlineObject {
  /// Returns a new [InlineObject] instance.
  InlineObject({

     this.meta,

     this.data,
  });

  @JsonKey(
    
    name: r'meta',
    required: false,
    includeIfNull: false,
  )


  final PaginatedMeta? meta;



  @JsonKey(
    
    name: r'data',
    required: false,
    includeIfNull: false,
  )


  final List<Organisasi>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is InlineObject &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory InlineObject.fromJson(Map<String, dynamic> json) => _$InlineObjectFromJson(json);

  Map<String, dynamic> toJson() => _$InlineObjectToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

