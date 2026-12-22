/// Format baku docs/26: tanggal `12 Des 2027, 18.15 WITA`,
/// ribuan dengan titik (`1.240`). Zona waktu aplikasi WITA.
abstract final class Format {
  static const _bulan = [
    'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
    'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
  ];

  static String tanggal(DateTime waktu) {
    final wita = waktu.toUtc().add(const Duration(hours: 8));
    final jam = wita.hour.toString().padLeft(2, '0');
    final menit = wita.minute.toString().padLeft(2, '0');
    return '${wita.day} ${_bulan[wita.month - 1]} ${wita.year}, '
        '$jam.$menit WITA';
  }

  static String angka(int nilai) {
    final negatif = nilai < 0;
    final digit = nilai.abs().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digit.length; i++) {
      if (i > 0 && (digit.length - i) % 3 == 0) buffer.write('.');
      buffer.write(digit[i]);
    }
    return negatif ? '-$buffer' : buffer.toString();
  }
}
