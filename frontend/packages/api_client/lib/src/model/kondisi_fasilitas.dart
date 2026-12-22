//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum KondisiFasilitas {
      @JsonValue(r'baik')
      baik(r'baik'),
      @JsonValue(r'perlu_perhatian')
      perluPerhatian(r'perlu_perhatian'),
      @JsonValue(r'rusak')
      rusak(r'rusak'),
      @JsonValue(r'penuh')
      penuh(r'penuh');

  const KondisiFasilitas(this.value);

  final String value;

  @override
  String toString() => value;
}
