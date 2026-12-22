/// Teks galat baku bila `message` kontrak tidak ada (docs/14).
/// Keputusan logika memakai `code`, bukan mencocokkan teks.
abstract final class ErrorText {
  static const jaringan =
      'Butuh sinyal. Catatan tersimpan di perangkat dan dikirim otomatis.';
  static const generik = 'Terjadi gangguan. Coba lagi sebentar lagi.';
  static const sesiBerakhir = 'Sesi berakhir. Masuk kembali untuk melanjutkan.';
  static const dataBelumLengkap =
      'Data belum lengkap. Mengambil ulang otomatis saat sinyal tersedia.';

  static const perKode = <String, String>{
    'validasi': 'Periksa kembali isian yang ditandai.',
    'tidak_sah': sesiBerakhir,
    'di_luar_lingkup': 'Aksi ini di luar lingkup tugas Anda.',
    'tidak_ditemukan': 'Data tidak ditemukan.',
    'status_tidak_sesuai': 'Status data tidak mengizinkan aksi ini.',
    'duplikat': 'Catatan sudah pernah diterima.',
    'rute_tidak_bersambung': 'Ruas rute belum tersambung.',
    'kapasitas_terlampaui': 'Jumlah melebihi kapasitas yang tersedia.',
    'terlalu_sering': 'Terlalu sering. Tunggu hitung mundur selesai.',
    'ai_tidak_tersedia':
        'Fitur AI sementara tidak tersedia; data lain tetap berjalan.',
    'data_historis_kurang': 'Data haul sebelumnya belum cukup.',
    'internal': generik,
    'fase_tidak_aktif': 'Fase ini belum aktif.',
  };

  static String untuk(String code, [String? message]) {
    if (message != null && message.isNotEmpty) return message;
    return perKode[code] ?? generik;
  }
}
