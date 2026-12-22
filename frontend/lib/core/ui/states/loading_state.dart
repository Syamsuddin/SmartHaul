import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/tokens.dart';

/// Spinner berbatas waktu: pemanggil wajib pindah ke ErrorState
/// setelah 10 detik untuk operasi online-only (docs/26).
class LoadingState extends StatelessWidget {
  const new({this.pesan = 'Memuat…', super.key});

  final String pesan;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Token.spasiHalaman),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: Token.spasiHalaman),
            Text(pesan, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
