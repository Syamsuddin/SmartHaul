// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_pull_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SyncPullResponse _$SyncPullResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'SyncPullResponse',
      json,
      ($checkedConvert) {
        final val = SyncPullResponse(
          serverTime: $checkedConvert(
            'server_time',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          haul: $checkedConvert(
            'haul',
            (v) => v == null ? null : Haul.fromJson(v as Map<String, dynamic>),
          ),
          penugasan: $checkedConvert(
            'penugasan',
            (v) => (v as List<dynamic>?)
                ?.map((e) => Penugasan.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          kantongParkir: $checkedConvert(
            'kantong_parkir',
            (v) => (v as List<dynamic>?)
                ?.map((e) => KantongParkir.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          zonaStiker: $checkedConvert(
            'zona_stiker',
            (v) => (v as List<dynamic>?)
                ?.map((e) => ZonaStiker.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          barang: $checkedConvert(
            'barang',
            (v) => (v as List<dynamic>?)
                ?.map((e) => Barang.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          dapur: $checkedConvert(
            'dapur',
            (v) => (v as List<dynamic>?)
                ?.map((e) => Dapur.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          posko: $checkedConvert(
            'posko',
            (v) => (v as List<dynamic>?)
                ?.map((e) => Posko.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          subposko: $checkedConvert(
            'subposko',
            (v) => (v as List<dynamic>?)
                ?.map((e) => Subposko.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          poskoKesehatan: $checkedConvert(
            'posko_kesehatan',
            (v) => (v as List<dynamic>?)
                ?.map((e) => PoskoKesehatan.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          fasilitasKebersihan: $checkedConvert(
            'fasilitas_kebersihan',
            (v) => (v as List<dynamic>?)
                ?.map(
                  (e) =>
                      FasilitasKebersihan.fromJson(e as Map<String, dynamic>),
                )
                .toList(),
          ),
          jalur: $checkedConvert(
            'jalur',
            (v) => (v as List<dynamic>?)
                ?.map((e) => Jalur.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          laporanSaya: $checkedConvert(
            'laporan_saya',
            (v) => (v as List<dynamic>?)
                ?.map((e) => Laporan.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          pengumuman: $checkedConvert(
            'pengumuman',
            (v) => (v as List<dynamic>?)
                ?.map((e) => Pengumuman.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          dihapus: $checkedConvert(
            'dihapus',
            (v) => (v as List<dynamic>?)
                ?.map(
                  (e) => SyncPullResponseDihapusInner.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'serverTime': 'server_time',
        'kantongParkir': 'kantong_parkir',
        'zonaStiker': 'zona_stiker',
        'poskoKesehatan': 'posko_kesehatan',
        'fasilitasKebersihan': 'fasilitas_kebersihan',
        'laporanSaya': 'laporan_saya',
      },
    );

Map<String, dynamic> _$SyncPullResponseToJson(
  SyncPullResponse instance,
) => <String, dynamic>{
  'server_time': ?instance.serverTime?.toIso8601String(),
  'haul': ?instance.haul?.toJson(),
  'penugasan': ?instance.penugasan?.map((e) => e.toJson()).toList(),
  'kantong_parkir': ?instance.kantongParkir?.map((e) => e.toJson()).toList(),
  'zona_stiker': ?instance.zonaStiker?.map((e) => e.toJson()).toList(),
  'barang': ?instance.barang?.map((e) => e.toJson()).toList(),
  'dapur': ?instance.dapur?.map((e) => e.toJson()).toList(),
  'posko': ?instance.posko?.map((e) => e.toJson()).toList(),
  'subposko': ?instance.subposko?.map((e) => e.toJson()).toList(),
  'posko_kesehatan': ?instance.poskoKesehatan?.map((e) => e.toJson()).toList(),
  'fasilitas_kebersihan': ?instance.fasilitasKebersihan
      ?.map((e) => e.toJson())
      .toList(),
  'jalur': ?instance.jalur?.map((e) => e.toJson()).toList(),
  'laporan_saya': ?instance.laporanSaya?.map((e) => e.toJson()).toList(),
  'pengumuman': ?instance.pengumuman?.map((e) => e.toJson()).toList(),
  'dihapus': ?instance.dihapus?.map((e) => e.toJson()).toList(),
};
