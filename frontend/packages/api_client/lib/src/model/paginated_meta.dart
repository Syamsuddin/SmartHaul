//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'paginated_meta.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PaginatedMeta {
  /// Returns a new [PaginatedMeta] instance.
  PaginatedMeta({

     this.page,

     this.perPage,

     this.total,
  });

  @JsonKey(
    
    name: r'page',
    required: false,
    includeIfNull: false,
  )


  final int? page;



  @JsonKey(
    
    name: r'per_page',
    required: false,
    includeIfNull: false,
  )


  final int? perPage;



  @JsonKey(
    
    name: r'total',
    required: false,
    includeIfNull: false,
  )


  final int? total;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PaginatedMeta &&
      other.page == page &&
      other.perPage == perPage &&
      other.total == total;

    @override
    int get hashCode =>
        page.hashCode +
        perPage.hashCode +
        total.hashCode;

  factory PaginatedMeta.fromJson(Map<String, dynamic> json) => _$PaginatedMetaFromJson(json);

  Map<String, dynamic> toJson() => _$PaginatedMetaToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

