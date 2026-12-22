//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum StatusKeanggotaan {
      @JsonValue(r'calon')
      calon(r'calon'),
      @JsonValue(r'aktif')
      aktif(r'aktif'),
      @JsonValue(r'nonaktif')
      nonaktif(r'nonaktif'),
      @JsonValue(r'ditolak')
      ditolak(r'ditolak');

  const StatusKeanggotaan(this.value);

  final String value;

  @override
  String toString() => value;
}
