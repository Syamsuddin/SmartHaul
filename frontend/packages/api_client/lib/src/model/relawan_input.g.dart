// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relawan_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelawanInput _$RelawanInputFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'RelawanInput',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['nama_lengkap', 'nik', 'hp', 'persetujuan'],
    );
    final val = RelawanInput(
      namaLengkap: $checkedConvert('nama_lengkap', (v) => v as String),
      nik: $checkedConvert('nik', (v) => v as String),
      tempatLahir: $checkedConvert('tempat_lahir', (v) => v as String?),
      tanggalLahir: $checkedConvert(
        'tanggal_lahir',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      jenisKelamin: $checkedConvert(
        'jenis_kelamin',
        (v) => $enumDecodeNullable(_$RelawanInputJenisKelaminEnumEnumMap, v),
      ),
      golonganDarah: $checkedConvert(
        'golongan_darah',
        (v) => $enumDecodeNullable(_$RelawanInputGolonganDarahEnumEnumMap, v),
      ),
      alamat: $checkedConvert('alamat', (v) => v as String?),
      hp: $checkedConvert('hp', (v) => v as String),
      pekerjaan: $checkedConvert('pekerjaan', (v) => v as String?),
      kecamatanId: $checkedConvert('kecamatan_id', (v) => v as String?),
      desaId: $checkedConvert('desa_id', (v) => v as String?),
      divisi: $checkedConvert('divisi', (v) => v as String?),
      keahlian: $checkedConvert(
        'keahlian',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      organisasiId: $checkedConvert('organisasi_id', (v) => v as String?),
      pasFotoBase64: $checkedConvert('pas_foto_base64', (v) => v as String?),
      fotoKtpBase64: $checkedConvert('foto_ktp_base64', (v) => v as String?),
      persetujuan: $checkedConvert('persetujuan', (v) => v as bool),
    );
    return val;
  },
  fieldKeyMap: const {
    'namaLengkap': 'nama_lengkap',
    'tempatLahir': 'tempat_lahir',
    'tanggalLahir': 'tanggal_lahir',
    'jenisKelamin': 'jenis_kelamin',
    'golonganDarah': 'golongan_darah',
    'kecamatanId': 'kecamatan_id',
    'desaId': 'desa_id',
    'organisasiId': 'organisasi_id',
    'pasFotoBase64': 'pas_foto_base64',
    'fotoKtpBase64': 'foto_ktp_base64',
  },
);

Map<String, dynamic> _$RelawanInputToJson(RelawanInput instance) =>
    <String, dynamic>{
      'nama_lengkap': instance.namaLengkap,
      'nik': instance.nik,
      'tempat_lahir': ?instance.tempatLahir,
      'tanggal_lahir': ?instance.tanggalLahir?.toIso8601String(),
      'jenis_kelamin':
          ?_$RelawanInputJenisKelaminEnumEnumMap[instance.jenisKelamin],
      'golongan_darah':
          ?_$RelawanInputGolonganDarahEnumEnumMap[instance.golonganDarah],
      'alamat': ?instance.alamat,
      'hp': instance.hp,
      'pekerjaan': ?instance.pekerjaan,
      'kecamatan_id': ?instance.kecamatanId,
      'desa_id': ?instance.desaId,
      'divisi': ?instance.divisi,
      'keahlian': ?instance.keahlian,
      'organisasi_id': ?instance.organisasiId,
      'pas_foto_base64': ?instance.pasFotoBase64,
      'foto_ktp_base64': ?instance.fotoKtpBase64,
      'persetujuan': instance.persetujuan,
    };

const _$RelawanInputJenisKelaminEnumEnumMap = {
  RelawanInputJenisKelaminEnum.L: 'L',
  RelawanInputJenisKelaminEnum.P: 'P',
};

const _$RelawanInputGolonganDarahEnumEnumMap = {
  RelawanInputGolonganDarahEnum.A: 'A',
  RelawanInputGolonganDarahEnum.B: 'B',
  RelawanInputGolonganDarahEnum.AB: 'AB',
  RelawanInputGolonganDarahEnum.O: 'O',
  RelawanInputGolonganDarahEnum.underscore: '-',
};
