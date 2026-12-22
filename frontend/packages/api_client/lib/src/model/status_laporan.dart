//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum StatusLaporan {
      @JsonValue(r'baru')
      baru(r'baru'),
      @JsonValue(r'ditugaskan')
      ditugaskan(r'ditugaskan'),
      @JsonValue(r'ditangani')
      ditangani(r'ditangani'),
      @JsonValue(r'selesai')
      selesai(r'selesai'),
      @JsonValue(r'diarsipkan')
      diarsipkan(r'diarsipkan');

  const StatusLaporan(this.value);

  final String value;

  @override
  String toString() => value;
}
