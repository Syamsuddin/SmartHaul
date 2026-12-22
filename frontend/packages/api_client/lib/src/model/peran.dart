//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum Peran {
      @JsonValue(r'admin')
      admin(r'admin'),
      @JsonValue(r'koordinator')
      koordinator(r'koordinator'),
      @JsonValue(r'petugas')
      petugas(r'petugas'),
      @JsonValue(r'relawan')
      relawan(r'relawan');

  const Peran(this.value);

  final String value;

  @override
  String toString() => value;
}
