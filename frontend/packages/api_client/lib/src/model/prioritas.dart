//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum Prioritas {
      @JsonValue(r'darurat')
      darurat(r'darurat'),
      @JsonValue(r'tinggi')
      tinggi(r'tinggi'),
      @JsonValue(r'normal')
      normal(r'normal'),
      @JsonValue(r'rendah')
      rendah(r'rendah');

  const Prioritas(this.value);

  final String value;

  @override
  String toString() => value;
}
