// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pesan_wa.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PesanWa _$PesanWaFromJson(Map<String, dynamic> json) => $checkedCreate(
  'PesanWa',
  json,
  ($checkedConvert) {
    final val = PesanWa(
      id: $checkedConvert('id', (v) => v as String?),
      waMsgId: $checkedConvert('wa_msg_id', (v) => v as String?),
      dariHpTersamar: $checkedConvert('dari_hp_tersamar', (v) => v as String?),
      isi: $checkedConvert('isi', (v) => v as String?),
      diterimaAt: $checkedConvert(
        'diterima_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      jenis: $checkedConvert(
        'jenis',
        (v) => $enumDecodeNullable(_$PesanWaJenisEnumEnumMap, v),
      ),
      drafAi: $checkedConvert(
        'draf_ai',
        (v) =>
            v == null ? null : LaporanInput.fromJson(v as Map<String, dynamic>),
      ),
      keyakinanAi: $checkedConvert('keyakinan_ai', (v) => v as num?),
      status: $checkedConvert(
        'status',
        (v) => $enumDecodeNullable(_$StatusPesanWaEnumMap, v),
      ),
      laporanId: $checkedConvert('laporan_id', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'waMsgId': 'wa_msg_id',
    'dariHpTersamar': 'dari_hp_tersamar',
    'diterimaAt': 'diterima_at',
    'drafAi': 'draf_ai',
    'keyakinanAi': 'keyakinan_ai',
    'laporanId': 'laporan_id',
  },
);

Map<String, dynamic> _$PesanWaToJson(PesanWa instance) => <String, dynamic>{
  'id': ?instance.id,
  'wa_msg_id': ?instance.waMsgId,
  'dari_hp_tersamar': ?instance.dariHpTersamar,
  'isi': ?instance.isi,
  'diterima_at': ?instance.diterimaAt?.toIso8601String(),
  'jenis': ?_$PesanWaJenisEnumEnumMap[instance.jenis],
  'draf_ai': ?instance.drafAi?.toJson(),
  'keyakinan_ai': ?instance.keyakinanAi,
  'status': ?_$StatusPesanWaEnumMap[instance.status],
  'laporan_id': ?instance.laporanId,
};

const _$PesanWaJenisEnumEnumMap = {
  PesanWaJenisEnum.laporan: 'laporan',
  PesanWaJenisEnum.tanya: 'tanya',
  PesanWaJenisEnum.lainnya: 'lainnya',
};

const _$StatusPesanWaEnumMap = {
  StatusPesanWa.baru: 'baru',
  StatusPesanWa.drafSiap: 'draf_siap',
  StatusPesanWa.dijadikanLaporan: 'dijadikan_laporan',
  StatusPesanWa.diarsipkan: 'diarsipkan',
  StatusPesanWa.tanyaDijawab: 'tanya_dijawab',
};
