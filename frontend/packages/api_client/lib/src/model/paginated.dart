//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:json_annotation/json_annotation.dart';

part 'paginated.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class Paginated {
  /// Returns a new [Paginated] instance.
  Paginated({

     this.meta,
  });

  @JsonKey(
    
    name: r'meta',
    required: false,
    includeIfNull: false,
  )


  final PaginatedMeta? meta;





    @override
    bool operator ==(Object other) => identical(this, other) || other is Paginated &&
      other.meta == meta;

    @override
    int get hashCode =>
        meta.hashCode;

  factory Paginated.fromJson(Map<String, dynamic> json) => _$PaginatedFromJson(json);

  Map<String, dynamic> toJson() => _$PaginatedToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

