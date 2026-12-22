//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'ringkasan_ai_rekomendasi_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RingkasanAiRekomendasiInner {
  /// Returns a new [RingkasanAiRekomendasiInner] instance.
  RingkasanAiRekomendasiInner({

     this.teks,

     this.modul,

     this.objekId,
  });

  @JsonKey(
    
    name: r'teks',
    required: false,
    includeIfNull: false,
  )


  final String? teks;



  @JsonKey(
    
    name: r'modul',
    required: false,
    includeIfNull: false,
  )


  final String? modul;



  @JsonKey(
    
    name: r'objek_id',
    required: false,
    includeIfNull: false,
  )


  final String? objekId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RingkasanAiRekomendasiInner &&
      other.teks == teks &&
      other.modul == modul &&
      other.objekId == objekId;

    @override
    int get hashCode =>
        teks.hashCode +
        modul.hashCode +
        (objekId == null ? 0 : objekId.hashCode);

  factory RingkasanAiRekomendasiInner.fromJson(Map<String, dynamic> json) => _$RingkasanAiRekomendasiInnerFromJson(json);

  Map<String, dynamic> toJson() => _$RingkasanAiRekomendasiInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

