// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relawan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Relawan _$RelawanFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Relawan',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['id', 'nama_lengkap', 'status_keanggotaan'],
    );
    final val = Relawan(
      id: $checkedConvert('id', (v) => v as String),
      namaLengkap: $checkedConvert('nama_lengkap', (v) => v as String),
      nikTersamar: $checkedConvert('nik_tersamar', (v) => v as String?),
      nik: $checkedConvert('nik', (v) => v as String?),
      tempatLahir: $checkedConvert('tempat_lahir', (v) => v as String?),
      tanggalLahir: $checkedConvert(
        'tanggal_lahir',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      jenisKelamin: $checkedConvert(
        'jenis_kelamin',
        (v) => $enumDecodeNullable(_$RelawanJenisKelaminEnumEnumMap, v),
      ),
      golonganDarah: $checkedConvert(
        'golongan_darah',
        (v) => $enumDecodeNullable(_$RelawanGolonganDarahEnumEnumMap, v),
      ),
      alamat: $checkedConvert('alamat', (v) => v as String?),
      hp: $checkedConvert('hp', (v) => v as String?),
      pekerjaan: $checkedConvert('pekerjaan', (v) => v as String?),
      kecamatanId: $checkedConvert('kecamatan_id', (v) => v as String?),
      desaId: $checkedConvert('desa_id', (v) => v as String?),
      divisi: $checkedConvert('divisi', (v) => v as String?),
      keahlian: $checkedConvert(
        'keahlian',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      organisasiId: $checkedConvert('organisasi_id', (v) => v as String?),
      penggunaId: $checkedConvert('pengguna_id', (v) => v as String?),
      adaPasFoto: $checkedConvert('ada_pas_foto', (v) => v as bool?),
      adaFotoKtp: $checkedConvert('ada_foto_ktp', (v) => v as bool?),
      statusKeanggotaan: $checkedConvert(
        'status_keanggotaan',
        (v) => $enumDecode(_$StatusKeanggotaanEnumMap, v),
      ),
      penugasanAktif: $checkedConvert(
        'penugasan_aktif',
        (v) => v == null ? null : Penugasan.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'namaLengkap': 'nama_lengkap',
    'nikTersamar': 'nik_tersamar',
    'tempatLahir': 'tempat_lahir',
    'tanggalLahir': 'tanggal_lahir',
    'jenisKelamin': 'jenis_kelamin',
    'golonganDarah': 'golongan_darah',
    'kecamatanId': 'kecamatan_id',
    'desaId': 'desa_id',
    'organisasiId': 'organisasi_id',
    'penggunaId': 'pengguna_id',
    'adaPasFoto': 'ada_pas_foto',
    'adaFotoKtp': 'ada_foto_ktp',
    'statusKeanggotaan': 'status_keanggotaan',
    'penugasanAktif': 'penugasan_aktif',
  },
);

Map<String, dynamic> _$RelawanToJson(Relawan instance) => <String, dynamic>{
  'id': instance.id,
  'nama_lengkap': instance.namaLengkap,
  'nik_tersamar': ?instance.nikTersamar,
  'nik': ?instance.nik,
  'tempat_lahir': ?instance.tempatLahir,
  'tanggal_lahir': ?instance.tanggalLahir?.toIso8601String(),
  'jenis_kelamin': ?_$RelawanJenisKelaminEnumEnumMap[instance.jenisKelamin],
  'golongan_darah': ?_$RelawanGolonganDarahEnumEnumMap[instance.golonganDarah],
  'alamat': ?instance.alamat,
  'hp': ?instance.hp,
  'pekerjaan': ?instance.pekerjaan,
  'kecamatan_id': ?instance.kecamatanId,
  'desa_id': ?instance.desaId,
  'divisi': ?instance.divisi,
  'keahlian': ?instance.keahlian,
  'organisasi_id': ?instance.organisasiId,
  'pengguna_id': ?instance.penggunaId,
  'ada_pas_foto': ?instance.adaPasFoto,
  'ada_foto_ktp': ?instance.adaFotoKtp,
  'status_keanggotaan': _$StatusKeanggotaanEnumMap[instance.statusKeanggotaan]!,
  'penugasan_aktif': ?instance.penugasanAktif?.toJson(),
};

const _$RelawanJenisKelaminEnumEnumMap = {
  RelawanJenisKelaminEnum.L: 'L',
  RelawanJenisKelaminEnum.P: 'P',
};

const _$RelawanGolonganDarahEnumEnumMap = {
  RelawanGolonganDarahEnum.A: 'A',
  RelawanGolonganDarahEnum.B: 'B',
  RelawanGolonganDarahEnum.AB: 'AB',
  RelawanGolonganDarahEnum.O: 'O',
  RelawanGolonganDarahEnum.underscore: '-',
};

const _$StatusKeanggotaanEnumMap = {
  StatusKeanggotaan.calon: 'calon',
  StatusKeanggotaan.aktif: 'aktif',
  StatusKeanggotaan.nonaktif: 'nonaktif',
  StatusKeanggotaan.ditolak: 'ditolak',
};
