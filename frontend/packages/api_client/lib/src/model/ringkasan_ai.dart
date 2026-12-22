//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/ringkasan_ai_rekomendasi_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ringkasan_ai.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RingkasanAi {
  /// Returns a new [RingkasanAi] instance.
  RingkasanAi({

     this.id,

     this.haulId,

     this.periodeMulai,

     this.periodeSelesai,

     this.isi,

     this.rekomendasi,

     this.status,

     this.dibuatAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'haul_id',
    required: false,
    includeIfNull: false,
  )


  final String? haulId;



  @JsonKey(
    
    name: r'periode_mulai',
    required: false,
    includeIfNull: false,
  )


  final DateTime? periodeMulai;



  @JsonKey(
    
    name: r'periode_selesai',
    required: false,
    includeIfNull: false,
  )


  final DateTime? periodeSelesai;



  @JsonKey(
    
    name: r'isi',
    required: false,
    includeIfNull: false,
  )


  final String? isi;



  @JsonKey(
    
    name: r'rekomendasi',
    required: false,
    includeIfNull: false,
  )


  final List<RingkasanAiRekomendasiInner>? rekomendasi;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final RingkasanAiStatusEnum? status;



  @JsonKey(
    
    name: r'dibuat_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? dibuatAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RingkasanAi &&
      other.id == id &&
      other.haulId == haulId &&
      other.periodeMulai == periodeMulai &&
      other.periodeSelesai == periodeSelesai &&
      other.isi == isi &&
      other.rekomendasi == rekomendasi &&
      other.status == status &&
      other.dibuatAt == dibuatAt;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        periodeMulai.hashCode +
        periodeSelesai.hashCode +
        isi.hashCode +
        rekomendasi.hashCode +
        status.hashCode +
        dibuatAt.hashCode;

  factory RingkasanAi.fromJson(Map<String, dynamic> json) => _$RingkasanAiFromJson(json);

  Map<String, dynamic> toJson() => _$RingkasanAiToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum RingkasanAiStatusEnum {
@JsonValue(r'antre')
antre(r'antre'),
@JsonValue(r'selesai')
selesai(r'selesai'),
@JsonValue(r'gagal')
gagal(r'gagal');

const RingkasanAiStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


