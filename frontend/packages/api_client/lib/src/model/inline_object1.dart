//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/pengguna.dart';
import 'package:json_annotation/json_annotation.dart';

part 'inline_object1.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class InlineObject1 {
  /// Returns a new [InlineObject1] instance.
  InlineObject1({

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


  final List<Pengguna>? data;





    @override
    bool operator ==(Object other) => identical(this, other) || other is InlineObject1 &&
      other.meta == meta &&
      other.data == data;

    @override
    int get hashCode =>
        meta.hashCode +
        data.hashCode;

  factory InlineObject1.fromJson(Map<String, dynamic> json) => _$InlineObject1FromJson(json);

  Map<String, dynamic> toJson() => _$InlineObject1ToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

