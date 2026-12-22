import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/tokens.dart';

/// Ikon + judul + aksi; satu-satunya cara menampilkan state kosong.
class EmptyState extends StatelessWidget {
  const new({
    required this.ikon,
    required this.judul,
    this.pesan,
    this.aksiLabel,
    this.onAksi,
    super.key,
  });

  final IconData ikon;
  final String judul;
  final String? pesan;
  final String? aksiLabel;
  final VoidCallback? onAksi;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Token.spasiHalaman),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 48, color: skema.onSurfaceVariant),
            const SizedBox(height: Token.spasiHalaman),
            Text(
              judul,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            if (pesan != null) ...[
              const SizedBox(height: Token.spasiSatuan * 2),
              Text(
                pesan!,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
            if (aksiLabel != null && onAksi != null) ...[
              const SizedBox(height: Token.spasiHalaman),
              FilledButton.tonal(onPressed: onAksi, child: Text(aksiLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
