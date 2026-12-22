import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/tokens.dart';

/// Wajib untuk terbitkan, nonaktifkan, batalkan, logout dengan antrean
/// (docs/26, selaras docs/22). Tombol destruktif merah.
class DialogKonfirmasi extends StatelessWidget {
  const new({
    required this.judul,
    required this.objek,
    required this.konsekuensi,
    required this.labelAksi,
    super.key,
  });

  final String judul;
  final String objek;
  final String konsekuensi;
  final String labelAksi;

  static Future<bool> tampil(
    BuildContext context, {
    required String judul,
    required String objek,
    required String konsekuensi,
    required String labelAksi,
  }) async {
    final hasil = await showDialog<bool>(
      context: context,
      builder: (_) => DialogKonfirmasi(
        judul: judul,
        objek: objek,
        konsekuensi: konsekuensi,
        labelAksi: labelAksi,
      ),
    );
    return hasil ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(judul),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(objek, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: Token.spasiSatuan * 2),
          Text(konsekuensi),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Batalkan'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: skema.error,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(labelAksi),
        ),
      ],
    );
  }
}
